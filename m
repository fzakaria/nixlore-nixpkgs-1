From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] apfsprogs: migrate to by-name
Date: Sun, 21 Jan 2024 16:33:23 +0000
Message-ID: <282635.patch.79393a0b8651@nixpkgs.nixlore.dev>
In-Reply-To: <282635@nixpkgs.nixlore.dev>
References: <282635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282635/commits/79393a0b8651641d2aa2a1d5234045eba6d53020
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apfsprogs/package.nix        | 45 ++++++++++++++++++++
 pkgs/tools/filesystems/apfsprogs/default.nix | 45 --------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 45 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/by-name/ap/apfsprogs/package.nix
 delete mode 100644 pkgs/tools/filesystems/apfsprogs/default.nix

diff --git a/pkgs/by-name/ap/apfsprogs/package.nix b/pkgs/by-name/ap/apfsprogs/package.nix
new file mode 100644
index 000000000000..015bb0b88d1b
--- /dev/null
+++ b/pkgs/by-name/ap/apfsprogs/package.nix
@@ -0,0 +1,45 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, nixosTests
+}:
+
+stdenv.mkDerivation {
+  pname = "apfsprogs";
+  version = "unstable-2023-06-06";
+
+  src = fetchFromGitHub {
+    owner = "linux-apfs";
+    repo = "apfsprogs";
+    rev = "91827679dfb1d6f5719fbe22fa67e89c17adb133";
+    hash = "sha256-gF7bOozAGGpuVP23mnPW81qH2gnVUdT9cxukzGJ+ydI=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+    make -C apfs-snap $makeFlags
+    make -C apfsck $makeFlags
+    make -C mkapfs $makeFlags
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    make -C apfs-snap install DESTDIR="$out" $installFlags
+    make -C apfsck install DESTDIR="$out" $installFlags
+    make -C mkapfs install DESTDIR="$out" $installFlags
+    runHook postInstall
+  '';
+
+  passthru.tests = {
+    apfs = nixosTests.apfs;
+  };
+
+  meta = with lib; {
+    description = "Experimental APFS tools for linux";
+    homepage = "https://github.com/linux-apfs/apfsprogs";
+    license = licenses.gpl2Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ Luflosi ];
+  };
+}
diff --git a/pkgs/tools/filesystems/apfsprogs/default.nix b/pkgs/tools/filesystems/apfsprogs/default.nix
deleted file mode 100644
index 015bb0b88d1b..000000000000
--- a/pkgs/tools/filesystems/apfsprogs/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, nixosTests
-}:
-
-stdenv.mkDerivation {
-  pname = "apfsprogs";
-  version = "unstable-2023-06-06";
-
-  src = fetchFromGitHub {
-    owner = "linux-apfs";
-    repo = "apfsprogs";
-    rev = "91827679dfb1d6f5719fbe22fa67e89c17adb133";
-    hash = "sha256-gF7bOozAGGpuVP23mnPW81qH2gnVUdT9cxukzGJ+ydI=";
-  };
-
-  buildPhase = ''
-    runHook preBuild
-    make -C apfs-snap $makeFlags
-    make -C apfsck $makeFlags
-    make -C mkapfs $makeFlags
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    make -C apfs-snap install DESTDIR="$out" $installFlags
-    make -C apfsck install DESTDIR="$out" $installFlags
-    make -C mkapfs install DESTDIR="$out" $installFlags
-    runHook postInstall
-  '';
-
-  passthru.tests = {
-    apfs = nixosTests.apfs;
-  };
-
-  meta = with lib; {
-    description = "Experimental APFS tools for linux";
-    homepage = "https://github.com/linux-apfs/apfsprogs";
-    license = licenses.gpl2Only;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ Luflosi ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e2ede1cc5483..41505ddae45b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3251,8 +3251,6 @@ with pkgs;
 
   apfs-fuse = callPackage ../tools/filesystems/apfs-fuse { };
 
-  apfsprogs = callPackage ../tools/filesystems/apfsprogs { };
-
   api-linter = callPackage ../development/tools/api-linter { };
 
   apk-tools = callPackage ../tools/package-management/apk-tools {
