From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] tomcat9,tomcat10: rename sha256 to hash
Date: Tue, 05 Dec 2023 18:34:16 +0000
Message-ID: <272317.patch.e1352a2e209a@nixpkgs.nixlore.dev>
In-Reply-To: <272317@nixpkgs.nixlore.dev>
References: <272317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272317/commits/e1352a2e209afb33a59daa75b64f8d17aa7c4a2f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e24c29c9cc13f0df11ba3d924aa99750800bcde6)
---
 pkgs/servers/http/tomcat/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/http/tomcat/default.nix b/pkgs/servers/http/tomcat/default.nix
index 02353eb55a65..e6e8bf440318 100644
--- a/pkgs/servers/http/tomcat/default.nix
+++ b/pkgs/servers/http/tomcat/default.nix
@@ -2,13 +2,13 @@
 
 let
 
-  common = { versionMajor, versionMinor, sha256 }: stdenv.mkDerivation (finalAttrs: {
+  common = { versionMajor, versionMinor, hash }: stdenv.mkDerivation (finalAttrs: {
     pname = "apache-tomcat";
     version = "${versionMajor}.${versionMinor}";
 
     src = fetchurl {
       url = "mirror://apache/tomcat/tomcat-${versionMajor}/v${finalAttrs.version}/bin/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
-      inherit sha256;
+      inherit hash;
     };
 
     outputs = [ "out" "webapps" ];
@@ -42,12 +42,12 @@ in {
   tomcat9 = common {
     versionMajor = "9";
     versionMinor = "0.83";
-    sha256 = "sha256-dgktroncHzrm3RFATWSFJ2GkAfGM03PJO1/37yzk+Qo=";
+    hash = "hash-dgktroncHzrm3RFATWSFJ2GkAfGM03PJO1/37yzk+Qo=";
   };
 
   tomcat10 = common {
     versionMajor = "10";
     versionMinor = "1.16";
-    sha256 = "sha256-QysLmKN3RQ8TuaR7gup9947QvPLuS3WRgrTH/cH+WEE=";
+    hash = "hash-QysLmKN3RQ8TuaR7gup9947QvPLuS3WRgrTH/cH+WEE=";
   };
 }
