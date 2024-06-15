From: "Adrian Pistol" <vifino@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nwipe: 0.34 -> 0.37; move to by-name
Date: Sat, 15 Jun 2024 09:51:54 +0000
Message-ID: <320026.patch.31ff88c94d38@nixpkgs.nixlore.dev>
In-Reply-To: <320026@nixpkgs.nixlore.dev>
References: <320026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320026/commits/31ff88c94d38bf1781ccf5f5eb1e5352a2a2135f
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nw/nwipe/package.nix     | 53 +++++++++++++++++++++++++++
 pkgs/tools/security/nwipe/default.nix | 43 ----------------------
 pkgs/top-level/all-packages.nix       |  2 -
 3 files changed, 53 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/by-name/nw/nwipe/package.nix
 delete mode 100644 pkgs/tools/security/nwipe/default.nix

diff --git a/pkgs/by-name/nw/nwipe/package.nix b/pkgs/by-name/nw/nwipe/package.nix
new file mode 100644
index 000000000000..33264c49e763
--- /dev/null
+++ b/pkgs/by-name/nw/nwipe/package.nix
@@ -0,0 +1,53 @@
+{ lib
+, stdenv
+, autoreconfHook
+, makeWrapper
+, fetchFromGitHub
+, ncurses
+, parted
+, pkg-config
+, libconfig
+, hdparm
+, smartmontools
+, dmidecode
+}:
+
+stdenv.mkDerivation rec {
+  pname = "nwipe";
+  version = "0.37";
+
+  src = fetchFromGitHub {
+    owner = "martijnvanbrummelen";
+    repo = "nwipe";
+    rev = "v${version}";
+    sha256 = "sha256-0mBiWKkMV8i9n158k843caulF90k43ctpMvKhc4HZxY";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    makeWrapper
+    pkg-config
+  ];
+
+  buildInputs = [
+    ncurses
+    parted
+    libconfig
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/nwipe \
+      --prefix PATH : ${lib.makeBinPath [ hdparm smartmontools dmidecode ]}
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "Securely erase disks";
+    mainProgram = "nwipe";
+    homepage = "https://github.com/martijnvanbrummelen/nwipe";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ vifino woffs ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/tools/security/nwipe/default.nix b/pkgs/tools/security/nwipe/default.nix
deleted file mode 100644
index 00c66f351930..000000000000
--- a/pkgs/tools/security/nwipe/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ lib
-, stdenv
-, autoreconfHook
-, fetchFromGitHub
-, ncurses
-, parted
-, pkg-config
-}:
-
-stdenv.mkDerivation rec {
-  pname = "nwipe";
-  version = "0.34";
-
-  src = fetchFromGitHub {
-    owner = "martijnvanbrummelen";
-    repo = "nwipe";
-    rev = "v${version}";
-    sha256 = "sha256-7WI8AwWkg9rOjAbOyDgCVOpeMxvJ5Bd1yvzfSv6TPLs=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-
-  buildInputs = [
-    ncurses
-    parted
-  ];
-
-  preConfigure = ''
-    sh init.sh || :
-  '';
-
-  meta = with lib; {
-    description = "Securely erase disks";
-    mainProgram = "nwipe";
-    homepage = "https://github.com/martijnvanbrummelen/nwipe";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ woffs ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 036ca0e13c8d..d41453571d8a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5937,8 +5937,6 @@ with pkgs;
 
   nsz = with python3.pkgs; toPythonApplication nsz;
 
-  nwipe = callPackage ../tools/security/nwipe { };
-
   nx2elf = callPackage ../tools/compression/nx2elf { };
 
   nx-libs = callPackage ../tools/X11/nx-libs { };
