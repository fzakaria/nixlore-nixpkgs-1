From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] littlefs-fuse: 2.7.3 -> 2.7.4
Date: Fri, 22 Dec 2023 05:01:11 +0000
Message-ID: <275970.patch.89f0e3a4b727@nixpkgs.nixlore.dev>
In-Reply-To: <275970@nixpkgs.nixlore.dev>
References: <275970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275970/commits/89f0e3a4b7273ea5c1dff92ec91bfae074ef82e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/littlefs-fuse/package.nix     | 27 +++++++++++++++++++
 .../filesystems/littlefs-fuse/default.nix     | 26 ------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 27 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/by-name/li/littlefs-fuse/package.nix
 delete mode 100644 pkgs/tools/filesystems/littlefs-fuse/default.nix

diff --git a/pkgs/by-name/li/littlefs-fuse/package.nix b/pkgs/by-name/li/littlefs-fuse/package.nix
new file mode 100644
index 000000000000..5eb2a265d004
--- /dev/null
+++ b/pkgs/by-name/li/littlefs-fuse/package.nix
@@ -0,0 +1,27 @@
+{ lib, stdenv, fetchFromGitHub, fuse }:
+
+stdenv.mkDerivation rec {
+  pname = "littlefs-fuse";
+  version = "2.7.4";
+  src = fetchFromGitHub {
+    owner = "littlefs-project";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-S4yLe6xugr/cQOmf4vS09ebCqFuDPCXySJKACr0AUDU=";
+  };
+  buildInputs = [ fuse ];
+  installPhase = ''
+    runHook preInstall
+    install -D lfs $out/bin/${pname}
+    ln -s $out/bin/${pname} $out/bin/mount.littlefs
+    ln -s $out/bin $out/sbin
+    runHook postInstall
+  '';
+  meta = src.meta // {
+    description = "A FUSE wrapper that puts the littlefs in user-space";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ ehmry ];
+    mainProgram = "littlefs-fuse";
+    inherit (fuse.meta) platforms;
+  };
+}
diff --git a/pkgs/tools/filesystems/littlefs-fuse/default.nix b/pkgs/tools/filesystems/littlefs-fuse/default.nix
deleted file mode 100644
index 736b370fb769..000000000000
--- a/pkgs/tools/filesystems/littlefs-fuse/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, fuse }:
-
-stdenv.mkDerivation rec {
-  pname = "littlefs-fuse";
-  version = "2.7.3";
-  src = fetchFromGitHub {
-    owner = "littlefs-project";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-8TrCAByblff2Vkk0MvnIYyAMoFW3s3fm3rLXrEjWoys=";
-  };
-  buildInputs = [ fuse ];
-  installPhase = ''
-    runHook preInstall
-    install -D lfs $out/bin/${pname}
-    ln -s $out/bin/${pname} $out/bin/mount.littlefs
-    ln -s $out/bin $out/sbin
-    runHook postInstall
-  '';
-  meta = src.meta // {
-    description = "A FUSE wrapper that puts the littlefs in user-space";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ ehmry ];
-    inherit (fuse.meta) platforms;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ae21ad1aeafb..0d51e5c2bde5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10008,8 +10008,6 @@ with pkgs;
 
   linuxwave = callPackage ../tools/audio/linuxwave { };
 
-  littlefs-fuse = callPackage ../tools/filesystems/littlefs-fuse { };
-
   lksctp-tools = callPackage ../os-specific/linux/lksctp-tools { };
 
   lldpd = callPackage ../tools/networking/lldpd { };
