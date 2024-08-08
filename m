From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] lldap: update to latest main
Date: Thu, 08 Aug 2024 01:25:11 +0000
Message-ID: <333125.patch.50d5fb20e987@nixpkgs.nixlore.dev>
In-Reply-To: <333125@nixpkgs.nixlore.dev>
References: <333125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333125/commits/50d5fb20e98793f40a5d7b832f9988bca0191d14
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/ldap/lldap/default.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/servers/ldap/lldap/default.nix b/pkgs/servers/ldap/lldap/default.nix
index 87dc81f6ed44..1556a3bf19e9 100644
--- a/pkgs/servers/ldap/lldap/default.nix
+++ b/pkgs/servers/ldap/lldap/default.nix
@@ -21,13 +21,13 @@ let
 
   commonDerivationAttrs = {
     pname = "lldap";
-    version = "0.5.1-alpha-6aa930";
+    version = "0.5.1-unstable-2024-08-09";
 
     src = fetchFromGitHub {
       owner = "lldap";
       repo = "lldap";
-      rev = "6aa9303339ac1793b4be9ae01c56a6369a5d77f0";
-      hash = "sha256-UbkpnPvDoTaioB0g1HBvRczqUEuPlVuH1gIVBU07RpY=";
+      rev = "4138963bee15f5423629c081ec88805d43b8235c";
+      hash = "sha256-g/Y+StSQQiA+1O0yh2xIhBHO9/MjM4QW1DNQIABTHdI=";
     };
 
     # `Cargo.lock` has git dependencies, meaning can't use `cargoHash`
@@ -40,11 +40,6 @@ let
       };
     };
 
-    patches = [
-      ## https://github.com/lldap/lldap/pull/947
-      ./947.patch
-    ];
-
   };
 
   frontend = rustPlatform.buildRustPackage (commonDerivationAttrs // {
@@ -69,7 +64,7 @@ let
 in rustPlatform.buildRustPackage (commonDerivationAttrs // {
   cargoBuildFlags = [ "-p" "lldap" "-p" "lldap_migration_tool" "-p" "lldap_set_password" ];
 
-  patches = commonDerivationAttrs.patches ++ [
+  patches = [
     ./0001-parameterize-frontend-location.patch
   ];
 
