From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Emacs: use --replace-warn instead of deprecated --replace
Date: Tue, 17 Sep 2024 18:11:58 +0000
Message-ID: <341656.c2356593782@nixpkgs.nixlore.dev>
In-Reply-To: <341656@nixpkgs.nixlore.dev>
References: <341656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341656#issuecomment-2356593782
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TIL: `builtins.path`

With this patch applied, the output hash of `emacs` does not change,

```diff
diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index f995b073d377..01b5b6fd2c2f 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -158,9 +158,12 @@ mkDerivation (finalAttrs: {
 
   patches = patches fetchpatch ++ lib.optionals withNativeCompilation [
     (substituteAll {
-      src = if lib.versionOlder finalAttrs.version "29"
-            then ./native-comp-driver-options-28.patch
-            else ./native-comp-driver-options.patch;
+      src = builtins.path {
+        path = if lib.versionOlder finalAttrs.version "29"
+               then ./native-comp-driver-options-28.patch
+               else ./native-comp-driver-options-29.patch;
+        name = "native-comp-driver-options.patch";
+      };
       backendPath = (lib.concatStringsSep " "
         (builtins.map (x: ''"-B${x}"'') ([
           # Paths necessary so the JIT compiler finds its libraries:

```
