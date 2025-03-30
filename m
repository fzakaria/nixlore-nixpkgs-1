From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rxp: 1.5.0 -> 1.5.2
Date: Sun, 30 Mar 2025 16:12:28 +0000
Message-ID: <394654.patch.08b4d7d8bbb4@nixpkgs.nixlore.dev>
In-Reply-To: <394654@nixpkgs.nixlore.dev>
References: <394654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394654/commits/08b4d7d8bbb4bcdba339afb5da58a36a0672434d
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- switch `src` from debian mirror to upstream url because debian does
not have 1.5.2 version
- update to 1.5.2, fixing build with gcc14
- remove clang specific flags as errors were fixed in new version
---
 pkgs/by-name/rx/rxp/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/rx/rxp/package.nix b/pkgs/by-name/rx/rxp/package.nix
index e36b34ae67d3..41c036089c24 100644
--- a/pkgs/by-name/rx/rxp/package.nix
+++ b/pkgs/by-name/rx/rxp/package.nix
@@ -6,15 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "rxp";
-  version = "1.5.0";
+  version = "1.5.2";
 
   src = fetchurl {
-    url = "mirror://debian/pool/main/r/rxp/rxp_${version}.orig.tar.gz";
-    sha256 = "0y365r36wzj4xn1dzhb03spxljnrx8vwqbiwnnwz4630129gzpm6";
+    url = "https://www.inf.ed.ac.uk/research/isddarch/admin/rxp-${version}.tar.gz";
+    hash = "sha256-+mQbSlGF0KHZYQyCRbnVr/WXLBoooNqU8+ONafbBRRM=";
   };
 
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=implicit-function-declaration -Wno-error=int-conversion";
-
   meta = {
     license = lib.licenses.gpl2Plus;
     description = "Validating XML parser written in C";
