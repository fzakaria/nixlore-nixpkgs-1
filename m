From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2025-01-25 -> nightly-2025-03-28
Date: Tue, 18 Mar 2025 18:56:42 +0000
Message-ID: <384323.r2695911337@nixpkgs.nixlore.dev>
In-Reply-To: <384323@nixpkgs.nixlore.dev>
References: <384323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384323#pullrequestreview-2695911337
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hopefully the last required patch => fixes building, and fixes updateScript. 

Also, you can run (https://wiki.nixos.org/wiki/Nixpkgs/Update_Scripts)

```bash
 nix-shell maintainers/scripts/update.nix --argstr package ruffle
```

to make sure that our update script does indeed work and that building also works on your end as well. Feel free to update the PR as well to a newer version.


```diff
diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
index f2349d7ce85f..349ad0048753 100644
--- a/pkgs/by-name/ru/ruffle/package.nix
+++ b/pkgs/by-name/ru/ruffle/package.nix
@@ -17,7 +17,10 @@
   libxkbcommon,
   openh264,
   versionCheckHook,
-  nix-update-script,
+  writeShellApplication,
+  curl,
+  jq,
+  nix-update,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ruffle";
@@ -26,7 +29,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ruffle-rs";
     repo = "ruffle";
-    tag = finalAttrs.version;
+    tag = lib.strings.removePrefix "0-" finalAttrs.version;
     hash = "sha256-gJx3rUnSEBNWM8/sxd2vSUNMb6Yop5KeYksJvLeUg+s=";
   };
 
@@ -36,11 +39,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env =
     let
-      versionDate = lib.removePrefix "nightly-" finalAttrs.version;
+      tag = lib.strings.removePrefix "0-" finalAttrs.version;
+      versionDate = lib.strings.removePrefix "0-nightly-" finalAttrs.version;
     in
     {
       VERGEN_IDEMPOTENT = "1";
-      VERGEN_GIT_SHA = finalAttrs.version;
+      VERGEN_GIT_SHA = tag;
       VERGEN_GIT_COMMIT_DATE = versionDate;
       VERGEN_GIT_COMMIT_TIMESTAMP = "${versionDate}T00:00:00Z";
     };
@@ -115,7 +119,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doInstallCheck = true;
 
   passthru = {
-    updateScript = nix-update-script { extraArgs = [ "--version=unstable" ]; };
+    updateScript = lib.getExe (writeShellApplication {
+      name = "ruffle-update";
+      runtimeInputs = [
+        curl
+        jq
+        nix-update
+      ];
+      text = ''
+        version="$( \
+          curl https://api.github.com/repos/ruffle-rs/ruffle/releases?per_page=1 | \
+          jq -r ".[0].tag_name" \
+        )"
+        exec nix-update --version "0-$version" ruffle
+      '';
+    });
   };
 
   meta = {
```
