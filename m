From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] keycloak: 26.1.4 -> 26.2.5
Date: Mon, 07 Jul 2025 10:09:25 +0000
Message-ID: <423165.patch.5c2e310e5424@nixpkgs.nixlore.dev>
In-Reply-To: <423165@nixpkgs.nixlore.dev>
References: <423165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423165/commits/5c2e310e54243fe6eff4e4508edeb55936d8de42
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/keycloak/keycloak/releases/tag/26.1.5
https://github.com/keycloak/keycloak/releases/tag/26.2.0
https://github.com/keycloak/keycloak/releases/tag/26.2.1
https://github.com/keycloak/keycloak/releases/tag/26.2.2
https://github.com/keycloak/keycloak/releases/tag/26.2.3
https://github.com/keycloak/keycloak/releases/tag/26.2.4
https://github.com/keycloak/keycloak/releases/tag/26.2.5
(cherry picked from commit 69f5b8d40fe18f4b709dc23cddacf60e07217222)
---
 pkgs/by-name/ke/keycloak/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/package.nix b/pkgs/by-name/ke/keycloak/package.nix
index 27b2790a7d8f..eb3c59e51697 100644
--- a/pkgs/by-name/ke/keycloak/package.nix
+++ b/pkgs/by-name/ke/keycloak/package.nix
@@ -24,11 +24,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "keycloak";
-  version = "26.1.4";
+  version = "26.2.5";
 
   src = fetchzip {
     url = "https://github.com/keycloak/keycloak/releases/download/${version}/keycloak-${version}.zip";
-    hash = "sha256-pYUiTVJRoUTXfFv7B2Oi+0xofMf5yjhNsqTnV8ehAlU=";
+    hash = "sha256-yXbHdznZlrz4T2+154cM+eAmPO/TR5kRCVVi26H66ok=";
   };
 
   nativeBuildInputs = [
@@ -52,9 +52,9 @@ stdenv.mkDerivation rec {
     + ''
       install_plugin() {
         if [ -d "$1" ]; then
-          find "$1" -type f \( -iname \*.ear -o -iname \*.jar \) -exec install -m 0500 "{}" "providers/" \;
+          find "$1" -type f \( -iname \*.ear -o -iname \*.jar \) -exec install -p -m 0500 "{}" "providers/" \;
         else
-          install -m 0500 "$1" "providers/"
+          install -p -m 0500 "$1" "providers/"
         fi
       }
       ${lib.concatMapStringsSep "\n" (pl: "install_plugin ${lib.escapeShellArg pl}") plugins}
