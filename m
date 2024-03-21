From: "Daniel Sidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] Apply suggestions from code review
Date: Thu, 21 Mar 2024 08:45:13 +0000
Message-ID: <297654.patch.3c333d566eab@nixpkgs.nixlore.dev>
In-Reply-To: <297654@nixpkgs.nixlore.dev>
References: <297654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297654/commits/3c333d566eab619b87d549bf3baa0f59c05e8552
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: lolbinarycat <dogedoge61+github@gmail.com>
Co-authored-by: Valentin Gagarin <valentin.gagarin@tweag.io>
---
 doc/build-helpers/fetchers.chapter.md | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
index 239df3949393..b58fa648f8ce 100644
--- a/doc/build-helpers/fetchers.chapter.md
+++ b/doc/build-helpers/fetchers.chapter.md
@@ -13,8 +13,8 @@ Nixpkgs provides its own fetchers, which work differently:
 - Built-in fetchers do not use [substituters](https://nixos.org/manual/nix/stable/command-ref/conf-file#conf-substituters).
   Derivations produced by Nixpkgs fetchers will use any configured binary cache transparently.
 
-This significantly reduces the time needed to evaluate code in Nixpkgs, and allows [Hydra](https://nixos.org/hydra) to retain and re-distribute sources used by Nixpkgs in the [public binary cache](https://cache.nixos.org).
-For these reasons, the Nix built-in fetchers are not allowed in Nixpkgs code.
+This significantly reduces the time needed to evaluate Nixpkgs, and allows [Hydra](https://nixos.org/hydra) to retain and re-distribute sources used by Nixpkgs in the [public binary cache](https://cache.nixos.org).
+For these reasons, Nix's built-in fetchers are not allowed in Nixpkgs.
 
 The following table summarises the differences:
 
@@ -86,7 +86,7 @@ Unless you understand how the fetcher you're using calculates the hash from the
    - `lib.fakeSha256`
    - `lib.fakeSha512`
 
-   Once you attempt to build, error messages with the calculated hashes will show up, which you then replace in the recipe.
+   Attempt to build, extract the calculated hashes from error messages, and put them into the recipe.
 
    :::{.warning}
    You must use one of these four fake hashes and not some arbitrarily-chosen hash.
@@ -118,7 +118,7 @@ fetchurl {
 ```
 
 **This will produce the same output as before!**
-To determine the new hash, set it to an empty value (it's a fake hash, hence the name of the method):
+Set the hash to an empty string:
 
 ```nix
 { fetchurl }:
