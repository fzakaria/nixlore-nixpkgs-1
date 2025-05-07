From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] givaro_3: drop
Date: Wed, 07 May 2025 13:20:16 +0000
Message-ID: <404922.patch.e7a9ba711225@nixpkgs.nixlore.dev>
In-Reply-To: <404922@nixpkgs.nixlore.dev>
References: <404922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404922/commits/e7a9ba7112257ecbebe58d4da0d7a70d5ea6f5a9
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The regular givaro is up-to-date and this version is at least 10 years old (upstream moved to Github at version 4 so I used that as a reference) and unmaintained. There's nothing that relies on it anymore.
---
 pkgs/development/libraries/givaro/3.nix | 33 -------------------------
 pkgs/top-level/aliases.nix              |  2 +-
 pkgs/top-level/all-packages.nix         |  1 -
 3 files changed, 1 insertion(+), 35 deletions(-)
 delete mode 100644 pkgs/development/libraries/givaro/3.nix

diff --git a/pkgs/development/libraries/givaro/3.nix b/pkgs/development/libraries/givaro/3.nix
deleted file mode 100644
index 605ce04e7d2a..000000000000
--- a/pkgs/development/libraries/givaro/3.nix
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
-  version = "3.8.0";
-  src = fetchurl {
-    url = "https://forge.imag.fr/frs/download.php/592/givaro-${version}.tar.gz";
-    sha256 = "1822ksv8653a84hvcz0vxl3nk8dqz7d41ys8rplq0zjjmvb2i5yq";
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
index 3dd551710eec..9d3442291e19 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -743,7 +743,7 @@ mapAliases {
     svn_all_fast_export = svn-all-fast-export;
     topGit = top-git;
   }; # Added 2021-01-14
-
+  givaro_3 = throw "'givaro_3' has been removed as it is end-of-life. Consider using the up-to-date 'givaro' instead"; # Added 2025-05-07
   givaro_3_7 = throw "'givaro_3_7' has been removed as it is end-of-life. Consider using the up-to-date 'givaro' instead"; # Added 2025-05-07
   gkraken = throw "'gkraken' has been deprecated by upstream. Consider using the replacement 'coolercontrol' instead."; # Added 2024-11-22
   glew-egl = lib.warnOnInstantiate "'glew-egl' is now provided by 'glew' directly" glew; # Added 2024-08-11
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 60bf1145d9ba..c37be36c62f3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8190,7 +8190,6 @@ with pkgs;
   };
 
   givaro = callPackage ../development/libraries/givaro { };
-  givaro_3 = callPackage ../development/libraries/givaro/3.nix { };
 
   ghp-import = with python3Packages; toPythonApplication ghp-import;
 
