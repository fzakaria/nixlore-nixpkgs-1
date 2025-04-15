From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librdf_raptor: drop
Date: Tue, 15 Apr 2025 02:56:42 +0000
Message-ID: <398752.patch.4884316af1d1@nixpkgs.nixlore.dev>
In-Reply-To: <398752@nixpkgs.nixlore.dev>
References: <398752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398752/commits/4884316af1d1baa8398a10fb0e0633267bd5e284
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/librdf/raptor.nix | 39 --------------------
 pkgs/top-level/aliases.nix                   |  1 +
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 1 insertion(+), 41 deletions(-)
 delete mode 100644 pkgs/development/libraries/librdf/raptor.nix

diff --git a/pkgs/development/libraries/librdf/raptor.nix b/pkgs/development/libraries/librdf/raptor.nix
deleted file mode 100644
index 627d7a43869d..000000000000
--- a/pkgs/development/libraries/librdf/raptor.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  libxml2,
-  curl,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "raptor";
-  version = "1.4.21";
-
-  src = fetchurl {
-    url = "http://download.librdf.org/source/raptor-${version}.tar.gz";
-    sha256 = "db3172d6f3c432623ed87d7d609161973d2f7098e3d2233d0702fbcc22cfd8ca";
-  };
-
-  buildInputs = [
-    libxml2
-    curl
-  ];
-
-  preBuild = ''
-    sed -e '/curl\/types/d' -i src/*.c src/*.h
-  '';
-
-  meta = {
-    description = "RDF Parser Toolkit";
-    homepage = "https://librdf.org/raptor";
-    license = with lib.licenses; [
-      lgpl21
-      asl20
-    ];
-    maintainers = [ lib.maintainers.marcweber ];
-    platforms = lib.platforms.linux;
-    # error: passing argument 2 of 'xmlSetStructuredErrorFunc' from incompatible pointer type [-Wincompatible-pointer-types]
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 816f42206132..2e107ffefe1f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -944,6 +944,7 @@ mapAliases {
   libquotient = libsForQt5.libquotient; # Added 2023-11-11
   librarian-puppet-go = throw "'librarian-puppet-go' has been removed, as it's upstream is unmaintained"; # Added 2024-06-10
   librdf = throw "'librdf' has been renamed to/replaced by 'lrdf'"; # Converted to throw 2024-10-17
+  librdf_raptor = throw "librdf_raptor has been remove due to failing to build and being unmaintained"; # Added 2025-04-14
   LibreArp = librearp; # Added 2024-06-12
   LibreArp-lv2 = librearp-lv2; # Added 2024-06-12
   libreddit = throw "'libreddit' has been removed because it is unmaintained upstream. Consider using 'redlib', a maintained fork"; # Added 2024-07-17
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 44ec2f5dc1f3..5688907e20c7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11068,8 +11068,6 @@ with pkgs;
     haskellLib = haskell.lib.compose;
   };
 
-  librdf_raptor = callPackage ../development/libraries/librdf/raptor.nix { };
-
   librdf_raptor2 = callPackage ../development/libraries/librdf/raptor2.nix { };
 
   librdf_rasqal = callPackage ../development/libraries/librdf/rasqal.nix { };
