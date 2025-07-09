From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] fetchhg: format with nixfmt-rfc-style
Date: Wed, 09 Jul 2025 07:58:27 +0000
Message-ID: <423720.patch.59b860e68987@nixpkgs.nixlore.dev>
In-Reply-To: <423720@nixpkgs.nixlore.dev>
References: <423720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423720/commits/59b860e68987cfdadf22ae0d0cdf941bef3f64cb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 34a5b1eb23129f8fb62c677e3760903f6d43228f)
---
 pkgs/build-support/fetchhg/default.nix | 64 +++++++++++++-------------
 1 file changed, 31 insertions(+), 33 deletions(-)

diff --git a/pkgs/build-support/fetchhg/default.nix b/pkgs/build-support/fetchhg/default.nix
index f22e32aca44a..1e5e76ec4ca0 100644
--- a/pkgs/build-support/fetchhg/default.nix
+++ b/pkgs/build-support/fetchhg/default.nix
@@ -9,43 +9,41 @@ lib.extendMkDerivation {
 
   extendDrvArgs =
     finalAttrs:
-{
-  name ? null,
-  url,
-  rev ? null,
-  sha256 ? null,
-  hash ? null,
-  fetchSubrepos ? false,
-  preferLocalBuild ? true,
-}:
-  # TODO: statically check if mercurial as the https support if the url starts with https.
-  {
-    name = "hg-archive" + (lib.optionalString (name != null) "-${name}");
-    builder = ./builder.sh;
-    nativeBuildInputs = [ mercurial ];
+    {
+      name ? null,
+      url,
+      rev ? null,
+      sha256 ? null,
+      hash ? null,
+      fetchSubrepos ? false,
+      preferLocalBuild ? true,
+    }:
+    # TODO: statically check if mercurial as the https support if the url starts with https.
+    {
+      name = "hg-archive" + (lib.optionalString (name != null) "-${name}");
+      builder = ./builder.sh;
+      nativeBuildInputs = [ mercurial ];
 
-    impureEnvVars = lib.fetchers.proxyImpureEnvVars;
+      impureEnvVars = lib.fetchers.proxyImpureEnvVars;
 
-    subrepoClause = lib.optionalString fetchSubrepos "S";
+      subrepoClause = lib.optionalString fetchSubrepos "S";
 
-    outputHashAlgo = if finalAttrs.hash != null && finalAttrs.hash != "" then null else "sha256";
-    outputHashMode = "recursive";
-    outputHash =
-      lib.throwIf
-        (finalAttrs.hash != null && sha256 != null)
-        "Only one of sha256 or hash can be set"
-        (
-          if finalAttrs.hash != null then
-            finalAttrs.hash
-          else if sha256 != null then
-            sha256
-          else
-            ""
-        );
+      outputHashAlgo = if finalAttrs.hash != null && finalAttrs.hash != "" then null else "sha256";
+      outputHashMode = "recursive";
+      outputHash =
+        lib.throwIf (finalAttrs.hash != null && sha256 != null) "Only one of sha256 or hash can be set"
+          (
+            if finalAttrs.hash != null then
+              finalAttrs.hash
+            else if sha256 != null then
+              sha256
+            else
+              ""
+          );
 
-    inherit url rev hash;
-    inherit preferLocalBuild;
-  };
+      inherit url rev hash;
+      inherit preferLocalBuild;
+    };
 
   # No ellipsis
   inheritFunctionArgs = false;
