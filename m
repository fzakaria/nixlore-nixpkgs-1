From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librdf_redland: remove unused pcre dependency
Date: Sun, 25 May 2025 20:30:56 +0000
Message-ID: <410918.patch.c75324835f54@nixpkgs.nixlore.dev>
In-Reply-To: <410918@nixpkgs.nixlore.dev>
References: <410918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410918/commits/c75324835f543f50a9ca202223679b64c8794be9
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pcre 1 is deprecated and should not be used.
`librdf_redland` previously offered optional pcre 1 support,
but has since completely removed that dependency.
Comparing build artifacts with and without pcre 1 using diffoscope,
the output is identical (apart from references to the $out nix store paths).
---
 pkgs/development/libraries/librdf/redland.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/librdf/redland.nix b/pkgs/development/libraries/librdf/redland.nix
index 3391a8cf6ee6..2640330fb188 100644
--- a/pkgs/development/libraries/librdf/redland.nix
+++ b/pkgs/development/libraries/librdf/redland.nix
@@ -7,7 +7,6 @@
   libxslt,
   perl,
   curl,
-  pcre,
   libxml2,
   librdf_rasqal,
   gmp,
@@ -40,7 +39,6 @@ stdenv.mkDerivation rec {
       openssl
       libxslt
       curl
-      pcre
       libxml2
       gmp
     ]
