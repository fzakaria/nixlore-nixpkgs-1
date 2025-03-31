From: =?utf-8?q?Jan_van_Br=C3=BCgge?= <supermanitu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] authentik,authentik.outposts.{ldap,radius}: 2024.12.1 -> 2024.12.4
Date: Mon, 31 Mar 2025 12:09:24 +0000
Message-ID: <394899.patch.a19b9dbcb8ab@nixpkgs.nixlore.dev>
In-Reply-To: <394899@nixpkgs.nixlore.dev>
References: <394899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394899/commits/a19b9dbcb8ab90219b61e653064614a7941bfc45
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/authentik/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
index 9b4187b15896..552c128d38fa 100644
--- a/pkgs/by-name/au/authentik/package.nix
+++ b/pkgs/by-name/au/authentik/package.nix
@@ -15,13 +15,13 @@
 }:
 
 let
-  version = "2024.12.1";
+  version = "2024.12.4";
 
   src = fetchFromGitHub {
     owner = "goauthentik";
     repo = "authentik";
     rev = "version/${version}";
-    hash = "sha256-CkUmsVKzAQ/VWIhtxWxlcGtrWVa8hxqsMqvfcsG5ktA=";
+    hash = "sha256-t5Jwu//zc49L7iWIVaIZ4ipOdxqSe9Qv3xKpPpWMq1s=";
   };
 
   meta = with lib; {
@@ -43,7 +43,7 @@ let
 
     sourceRoot = "source/website";
 
-    outputHash = "sha256-SONw9v67uuVk8meRIuS1KaBGbej6Gbz6nZxPDnHfCwQ=";
+    outputHash = "sha256-JBFDpLGaED05pHZ4ihwqNEFf8qBOAcTByVdF49hESAk=";
     outputHashMode = "recursive";
 
     nativeBuildInputs = [
@@ -53,7 +53,7 @@ let
 
     buildPhase = ''
       npm ci --cache ./cache
-      rm -r ./cache
+      rm -r ./cache node_modules/@parcel/watcher-linux-* node_modules/.package-lock.json
     '';
 
     installPhase = ''
