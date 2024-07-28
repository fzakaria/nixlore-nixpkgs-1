From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs updater: trivialBuild -> melpaBuild
Date: Sun, 28 Jul 2024 13:15:40 +0000
Message-ID: <329008.c2254515957@nixpkgs.nixlore.dev>
In-Reply-To: <329008@nixpkgs.nixlore.dev>
References: <329008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329008#issuecomment-2254515957
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have verified that with this diff, the build results are the same bit-by-bit.

```diff
--- a/pkgs/applications/editors/emacs/elisp-packages/updater-emacs.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/updater-emacs.nix
@@ -3,9 +3,10 @@ let
 
   emacsEnv = pkgs.emacs.pkgs.withPackages (epkgs: let
 
-    promise = epkgs.trivialBuild {
+    promise = epkgs.melpaBuild {
       pname = "promise";
       version = "1";
+      packageRequires = [ epkgs.async ];
       src = pkgs.fetchFromGitHub {
         owner = "bendlas";
         repo = "emacs-promise";
@@ -14,7 +15,7 @@ let
       };
     };
 
-    semaphore = epkgs.trivialBuild {
+    semaphore = epkgs.melpaBuild {
       pname = "semaphore";
       version = "1";
       packageRequires = [ promise ];
```

---

Weird,  I think I have posted this.
