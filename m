From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msr-tools: drop
Date: Sat, 10 May 2025 10:32:44 +0000
Message-ID: <405858.patch.8568d89cac02@nixpkgs.nixlore.dev>
In-Reply-To: <405858@nixpkgs.nixlore.dev>
References: <405858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405858/commits/8568d89cac02f8f09b3d1a26fcb90131c2ce7b24
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream nor nixpkgs package hasn't seen any activity since 2017. The upstream source link is dead and it just builds because the source tarball is cached. Intel itself archived the project in 2022, see https://github.com/intel/msr-tools
---
 pkgs/by-name/ms/msr-tools/package.nix | 31 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 31 deletions(-)
 delete mode 100644 pkgs/by-name/ms/msr-tools/package.nix

diff --git a/pkgs/by-name/ms/msr-tools/package.nix b/pkgs/by-name/ms/msr-tools/package.nix
deleted file mode 100644
index e725b36f3492..000000000000
--- a/pkgs/by-name/ms/msr-tools/package.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  unzip,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "msr-tools";
-  version = "1.3";
-
-  src = fetchurl {
-    url = "https://01.org/sites/default/files/downloads/msr-tools/${pname}-${version}.zip";
-    sha256 = "07hxmddg0l31kjfmaq84ni142lbbvgq6391r8bd79wpm819pnigr";
-  };
-
-  nativeBuildInputs = [ unzip ];
-
-  preInstall = ''
-    mkdir -p $out/bin
-    substituteInPlace Makefile \
-      --replace /usr/sbin $out/bin
-  '';
-
-  meta = with lib; {
-    description = "Tool to read/write from/to MSR CPU registers on Linux";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ peterhoeg ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6c275304bfee..5ec7868f6c19 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1219,6 +1219,7 @@ mapAliases {
   mq-cli = throw "'mq-cli' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
   mrkd = throw "'mrkd' has been removed as it is unmaintained since 2021"; # Added 2024-12-21
   msp430NewlibCross = msp430Newlib; # Added 2024-09-06
+  msr-tools = throw "'msr-tools' has been removed because upstream is unavailable"; # Added 2025-05-10
   mumps_par = lib.warnOnInstantiate "mumps_par has been renamed to mumps-mpi" mumps-mpi; # Added 2025-05-07
   mupdf_1_17 = throw "'mupdf_1_17' has been removed due to being outdated and insecure. Consider using 'mupdf' instead."; # Added 2024-08-22
   music-player = throw "'music-player' has been removed due to lack of maintenance upstream. Consider using 'fum' or 'termusic' instead."; # Added 2025-05-02
