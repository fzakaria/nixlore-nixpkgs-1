From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re-flex_3: inits at version 3.2.11
Date: Fri, 14 Feb 2025 19:13:24 +0000
Message-ID: <381176.c2660083024@nixpkgs.nixlore.dev>
In-Reply-To: <381176@nixpkgs.nixlore.dev>
References: <381176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381176#issuecomment-2660083024
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some suggestions:
```diff
diff --git a/pkgs/by-name/re/re-flex_3/package.nix b/pkgs/by-name/re/re-flex_3/package.nix
index 8b2a9eb787a9..491fc6ca74e2 100644
--- a/pkgs/by-name/re/re-flex_3/package.nix
+++ b/pkgs/by-name/re/re-flex_3/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
-  fetchFromGitHub,
   stdenv,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -23,9 +25,16 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "bin"}/bin/reflex";
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script {};
+
   meta = {
     description = ''
-      High-performance C++ regex library and lexical analyzer generator with Unicode support.
+      High-performance C++ regex library and lexical analyzer generator with Unicode support
     '';
     longDescription = ''
       High-performance C++ regex library and lexical analyzer generator with Unicode support.
@@ -33,11 +42,11 @@ stdenv.mkDerivation (finalAttrs: {
       Seamlessly integrates with Bison and other parsers.
     '';
     homepage = "https://www.genivia.com/reflex.html";
+    changelog = "https://github.com/Genivia/RE-flex?tab=readme-ov-file#changelog";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ m1dugh ];
     mainProgram = "reflex";
-    changelog = "https://github.com/Genivia/RE-flex?tab=readme-ov-file#changelog";
   };
 
 })
```
