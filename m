From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/26] buildHomeAssistantComponent: support components in src root
Date: Thu, 12 Dec 2024 02:15:59 +0000
Message-ID: <364426.patch.ba5ed7f37396@nixpkgs.nixlore.dev>
In-Reply-To: <364426@nixpkgs.nixlore.dev>
References: <364426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364426/commits/ba5ed7f373963a185e9a44bda11d256a5922f036
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/build-custom-component/default.nix  | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/build-custom-component/default.nix b/pkgs/servers/home-assistant/build-custom-component/default.nix
index ccc869c52c22..b413da8bd91c 100644
--- a/pkgs/servers/home-assistant/build-custom-component/default.nix
+++ b/pkgs/servers/home-assistant/build-custom-component/default.nix
@@ -1,5 +1,4 @@
 {
-  lib,
   home-assistant,
   makeSetupHook,
 }:
@@ -21,13 +20,18 @@ in
 home-assistant.python.pkgs.buildPythonPackage (
   {
     pname = "${owner}/${domain}";
-    inherit format;
+    inherit version format;
 
     installPhase = ''
       runHook preInstall
 
       mkdir $out
-      cp -r ./custom_components/ $out/
+      if [[ -f ./manifest.json ]]; then
+        mkdir $out/custom_components
+        cp -R $(realpath .)  $out/custom_components/
+      else
+        cp -r ./custom_components/ $out/
+      fi
 
       # optionally copy sentences, if they exist
       cp -r ./custom_sentences/ $out/ || true
