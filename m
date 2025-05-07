From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] givaro_3_7: drop
Date: Wed, 07 May 2025 13:20:15 +0000
Message-ID: <404922.patch.5c462f5e08c5@nixpkgs.nixlore.dev>
In-Reply-To: <404922@nixpkgs.nixlore.dev>
References: <404922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404922/commits/5c462f5e08c58f22fa30528b31de863ab544846d
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The regular givaro is up-to-date and this version is at least 10 years old (upstream moved to Github at version 4 so I used that as a reference) and unmaintained. There's nothing that relies on it anymore.
---
 pkgs/development/libraries/givaro/3.7.nix | 33 -----------------------
 pkgs/top-level/aliases.nix                |  1 +
 pkgs/top-level/all-packages.nix           |  1 -
 3 files changed, 1 insertion(+), 34 deletions(-)
 delete mode 100644 pkgs/development/libraries/givaro/3.7.nix

diff --git a/pkgs/development/libraries/givaro/3.7.nix b/pkgs/development/libraries/givaro/3.7.nix
deleted file mode 100644
index e3472d2d0bf7..000000000000
--- a/pkgs/development/libraries/givaro/3.7.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  automake,
-  autoconf,
-  libtool,
-  autoreconfHook,
-  gmpxx,
-}:
-stdenv.mkDerivation rec {
-  pname = "givaro";
-  version = "3.7.2";
-  src = fetchurl {
-    url = "https://forge.imag.fr/frs/download.php/370/givaro-${version}.tar.gz";
-    sha256 = "0lf5cnbyr27fw7klc3zabkb1979dn67jmrjz6pa3jzw2ng74x9b3";
-  };
-  nativeBuildInputs = [
-    autoreconfHook
-    autoconf
-    automake
-  ];
-  buildInputs = [
-    libtool
-    gmpxx
-  ];
-  meta = {
-    description = "C++ library for arithmetic and algebraic computations";
-    license = lib.licenses.cecill-b;
-    maintainers = [ lib.maintainers.raskin ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ca3b4c3a7efe..3dd551710eec 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -744,6 +744,7 @@ mapAliases {
     topGit = top-git;
   }; # Added 2021-01-14
 
+  givaro_3_7 = throw "'givaro_3_7' has been removed as it is end-of-life. Consider using the up-to-date 'givaro' instead"; # Added 2025-05-07
   gkraken = throw "'gkraken' has been deprecated by upstream. Consider using the replacement 'coolercontrol' instead."; # Added 2024-11-22
   glew-egl = lib.warnOnInstantiate "'glew-egl' is now provided by 'glew' directly" glew; # Added 2024-08-11
   glfw-wayland = glfw; # Added 2024-04-19
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bd8561acc5ee..60bf1145d9ba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8191,7 +8191,6 @@ with pkgs;
 
   givaro = callPackage ../development/libraries/givaro { };
   givaro_3 = callPackage ../development/libraries/givaro/3.nix { };
-  givaro_3_7 = callPackage ../development/libraries/givaro/3.7.nix { };
 
   ghp-import = with python3Packages; toPythonApplication ghp-import;
 
