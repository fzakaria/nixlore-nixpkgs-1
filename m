From: "jacobi petrucciani" <j@cobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] genpass: add missing zlib dependency
Date: Tue, 31 Dec 2024 01:09:24 +0000
Message-ID: <369535.patch.fb4eb8a49b57@nixpkgs.nixlore.dev>
In-Reply-To: <369535@nixpkgs.nixlore.dev>
References: <369535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369535/commits/fb4eb8a49b57a345212ae9bb9e2ba8080d6fc741
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/genpass/default.nix | 11 +++--------
 pkgs/top-level/all-packages.nix         |  4 +---
 2 files changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/tools/security/genpass/default.nix b/pkgs/tools/security/genpass/default.nix
index 009f59619a34..5fd2fd3b0b72 100644
--- a/pkgs/tools/security/genpass/default.nix
+++ b/pkgs/tools/security/genpass/default.nix
@@ -1,11 +1,8 @@
 {
   lib,
-  stdenv,
   fetchgit,
   rustPlatform,
-  CoreFoundation,
-  libiconv,
-  Security,
+  zlib,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "genpass";
@@ -19,10 +16,8 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-ls3tzZ+gtZQlObmbtwJDq6N/f5nY+Ps7RL5R/fR5Vgg=";
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    CoreFoundation
-    libiconv
-    Security
+  buildInputs = [
+    zlib
   ];
 
   meta = with lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 844ba5a100d6..aa543c363350 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1804,9 +1804,7 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  genpass = callPackage ../tools/security/genpass {
-    inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
-  };
+  genpass = callPackage ../tools/security/genpass { };
 
   gammaray = qt6Packages.callPackage ../development/tools/gammaray { };
 
