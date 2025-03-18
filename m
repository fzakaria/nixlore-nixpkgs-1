From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2025-01-25 -> nightly-2025-03-28
Date: Tue, 18 Mar 2025 17:31:43 +0000
Message-ID: <384323.c2734140946@nixpkgs.nixlore.dev>
In-Reply-To: <384323@nixpkgs.nixlore.dev>
References: <384323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384323#issuecomment-2734140946
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the best I can come up with. Seems to work. Thoughts?

```diff
diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
index f2349d7ce85f..98219a43c085 100644
--- a/pkgs/by-name/ru/ruffle/package.nix
+++ b/pkgs/by-name/ru/ruffle/package.nix
@@ -17,7 +17,10 @@
   libxkbcommon,
   openh264,
   versionCheckHook,
-  nix-update-script,
+  nix-update,
+  writeScript,
+  curl,
+  jq,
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
 
@@ -115,7 +118,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doInstallCheck = true;
 
   passthru = {
-    updateScript = nix-update-script { extraArgs = [ "--version=unstable" ]; };
+    updateScript = writeScript "ruffle-update" ''
+      #!${stdenvNoCC.shell}
+      set -eu -o pipefail
+      version="$( \
+        ${lib.getExe curl} https://api.github.com/repos/ruffle-rs/ruffle/releases?per_page=1 | \
+        ${lib.getExe jq} -r ".[0].tag_name" \
+      )"
+      exec ${lib.getExe nix-update} --version "0-$version" ruffle
+    '';
   };
 
   meta = {
```

`nix-update` does have a case for "There's junk we need to remove from the upstream version" but, as far as I can tell, not the _inverse_ case of "We need to add junk to the beginning of the version". So instead, I just manually grab the latest release information from GitHub's API and calculate the version manually, then still let `nix-update` handle the rest.
