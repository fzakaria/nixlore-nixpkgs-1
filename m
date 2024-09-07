From: "Matthew McMillan" <3170853+UnsolvedCypher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] so: fix build
Date: Sat, 07 Sep 2024 17:54:23 +0000
Message-ID: <340345.patch.7dac292e9a2c@nixpkgs.nixlore.dev>
In-Reply-To: <340345@nixpkgs.nixlore.dev>
References: <340345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340345/commits/7dac292e9a2c860fe5f5b982cc7d7534cdb31ce5
X-GitHub-Login: UnsolvedCypher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/so/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/so/package.nix b/pkgs/by-name/so/so/package.nix
index ce5077932b05..9c837f4ae269 100644
--- a/pkgs/by-name/so/so/package.nix
+++ b/pkgs/by-name/so/so/package.nix
@@ -11,7 +11,7 @@
 }:
 
 let
-  inherit (darwin.apple_sdk.frameworks) Security;
+  inherit (darwin.apple_sdk.frameworks) CoreServices Security SystemConfiguration;
   self = rustPlatform.buildRustPackage {
     pname = "so";
     version = "0.4.10";
@@ -33,7 +33,9 @@ let
       [ openssl ]
       ++ lib.optionals stdenv.isDarwin [
         libiconv
+        CoreServices
         Security
+        SystemConfiguration
       ];
 
     strictDeps = true;
@@ -56,7 +58,10 @@ let
       changelog = "https://github.com/samtay/so/blob/main/CHANGELOG.md";
       mainProgram = "so";
       license = lib.licenses.mit;
-      maintainers = with lib.maintainers; [ AndersonTorres ];
+      maintainers = with lib.maintainers; [
+        AndersonTorres
+        unsolvedcypher
+      ];
     };
   };
 in
