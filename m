From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] php84Extensions.pcov: 1.0.11 -> 1.0.12
Date: Mon, 17 Feb 2025 20:48:51 +0000
Message-ID: <382927.patch.6dfdfc9c3a7a@nixpkgs.nixlore.dev>
In-Reply-To: <382927@nixpkgs.nixlore.dev>
References: <382927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382927/commits/6dfdfc9c3a7a5e5f98ec6c4379ed89c02517c916
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/pcov/default.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/php-packages/pcov/default.nix b/pkgs/development/php-packages/pcov/default.nix
index 02af71c12e6e..1b990d02fd9e 100644
--- a/pkgs/development/php-packages/pcov/default.nix
+++ b/pkgs/development/php-packages/pcov/default.nix
@@ -1,14 +1,13 @@
 {
   buildPecl,
   lib,
-  php,
   pcre2,
   fetchFromGitHub,
   fetchpatch,
 }:
 
 let
-  version = "1.0.11";
+  version = "1.0.12";
 in
 buildPecl {
   inherit version;
@@ -17,8 +16,8 @@ buildPecl {
   src = fetchFromGitHub {
     owner = "krakjoe";
     repo = "pcov";
-    rev = "v${version}";
-    sha256 = "sha256-lyY17Y9chpTO8oeWmDGSh0YSnipYqCuy1qmn9su5Eu8=";
+    tag = "v${version}";
+    hash = "sha256-lyY17Y9chpTO8oeWmDGSh0YSnipYqCuy1qmn9su5Eu8=";
   };
 
   buildInputs = [ pcre2 ];
@@ -27,15 +26,15 @@ buildPecl {
     # Allow building for PHP 8.4
     (fetchpatch {
       url = "https://github.com/krakjoe/pcov/commit/7d764c7c2555e8287351961d72be3ebec4d8743f.patch";
-      sha256 = "sha256-5wIHrrCwUXQpPdUg+3Kwyop5yvOzQQ3qc4pQXU8q2OM=";
+      hash = "sha256-5wIHrrCwUXQpPdUg+3Kwyop5yvOzQQ3qc4pQXU8q2OM=";
     })
   ];
 
-  meta = with lib; {
+  meta = {
     changelog = "https://github.com/krakjoe/pcov/releases/tag/v${version}";
     description = "Self contained php-code-coverage compatible driver for PHP";
-    license = licenses.php301;
+    license = lib.licenses.php301;
     homepage = "https://github.com/krakjoe/pcov";
-    maintainers = teams.php.members;
+    maintainers = lib.teams.php.members;
   };
 }
