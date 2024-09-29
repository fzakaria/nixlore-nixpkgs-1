From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] antora-lunr-extension: init at 1.0.0-alpha.8
Date: Sun, 29 Sep 2024 19:59:39 +0000
Message-ID: <332341.c2381583766@nixpkgs.nixlore.dev>
In-Reply-To: <332341@nixpkgs.nixlore.dev>
References: <332341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332341#issuecomment-2381583766
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > how to pass files as an explicit argument when packages are not explicitly defined in `pkgs/top-level/all-packages.nix`, but in `pkgs/by-name/*/*`?
>
> [...]
>
> In this case, you want to have `pkgs/by-name/an/antora-lunr-extension/package.nix` accept `antora`, then do:
>
> ```
> passthru.tests.run = antora.tests.run.override { antora-lunr-extension-test = true; };
> ```
>
> Instead of taking a dependency in your derivation on a _path_, take a dependency on the _package_.

I rebased your elegant proposal into commit https://github.com/NixOS/nixpkgs/pull/332341/commits/42a162d8fd736fae6e9d17d8c65cdf5c3dcc7f94 ("antora-lunr-extension: init at 1.0.0-alpha.8"):
```patch
From 17c1ec3fff056b4d50c0d5ef2fd9121a5a94e976 Mon Sep 17 00:00:00 2001
From: NAHO <90870942+trueNAHO@users.noreply.github.com>
Date: Sun, 29 Sep 2024 12:05:23 +0200
Subject: [PATCH] antora-lunr-extension: do not access files outside package

---
 pkgs/by-name/an/antora-lunr-extension/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/antora-lunr-extension/package.nix b/pkgs/by-name/an/antora-lunr-extension/package.nix
index 222580dec7a7..4a3c78554db6 100644
--- a/pkgs/by-name/an/antora-lunr-extension/package.nix
+++ b/pkgs/by-name/an/antora-lunr-extension/package.nix
@@ -1,6 +1,6 @@
 {
+  antora,
   buildNpmPackage,
-  callPackage,
   fetchFromGitLab,
   lib,
   nix-update-script,
@@ -23,7 +23,7 @@ buildNpmPackage rec {
   npmDepsHash = "sha256-EtjZL6U/uSGSYSqtuatCkdWP0NHxRuht13D9OaM4x00=";

   passthru = {
-    tests.run = callPackage ../antora/test {
+    tests.run = antora.tests.run.override {
       antora-lunr-extension-test = true;
     };

--
```
I might have figured this out myself if the error message did not get me stuck on `pkgs/top-level/all-packages.nix`. @philiptaron Should I submit a PR to update it to mention checking other package attributes too?
