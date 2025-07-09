From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] fetchhg: allow hash to be empty string and move assertion down under outputHash
Date: Wed, 09 Jul 2025 07:58:24 +0000
Message-ID: <423720.patch.fc9e4be58ff6@nixpkgs.nixlore.dev>
In-Reply-To: <423720@nixpkgs.nixlore.dev>
References: <423720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423720/commits/fc9e4be58ff61d0adf398bbb897a66d1d26ed736
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c6b8e4470cae3b2e14049f5a4a59a82444fdbb5b)
---
 pkgs/build-support/fetchhg/default.nix | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/build-support/fetchhg/default.nix b/pkgs/build-support/fetchhg/default.nix
index dd6a8cfa87be..48255b984aca 100644
--- a/pkgs/build-support/fetchhg/default.nix
+++ b/pkgs/build-support/fetchhg/default.nix
@@ -13,9 +13,6 @@
   preferLocalBuild ? true,
 }:
 
-if hash != null && sha256 != null then
-  throw "Only one of sha256 or hash can be set"
-else
   # TODO: statically check if mercurial as the https support if the url starts with https.
   stdenvNoCC.mkDerivation {
     name = "hg-archive" + (lib.optionalString (name != null) "-${name}");
@@ -26,15 +23,20 @@ else
 
     subrepoClause = lib.optionalString fetchSubrepos "S";
 
-    outputHashAlgo = if hash != null then null else "sha256";
+    outputHashAlgo = if hash != null && hash != "" then null else "sha256";
     outputHashMode = "recursive";
     outputHash =
-      if hash != null then
-        hash
-      else if sha256 != null then
-        sha256
-      else
-        lib.fakeSha256;
+      lib.throwIf
+        (hash != null && sha256 != null)
+        "Only one of sha256 or hash can be set"
+        (
+          if hash != null then
+            hash
+          else if sha256 != null then
+            sha256
+          else
+            ""
+        );
 
     inherit url rev;
     inherit preferLocalBuild;
