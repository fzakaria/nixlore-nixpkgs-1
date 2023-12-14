From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: Test for broken URLs in `manpage-urls.json`
Date: Thu, 14 Dec 2023 20:36:56 +0000
Message-ID: <273773.rc1427258353@nixpkgs.nixlore.dev>
In-Reply-To: <273773.rc1427145281@nixpkgs.nixlore.dev>
References: <273773@nixpkgs.nixlore.dev> <273773.rc1427145281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273773#discussion_r1427258353
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/default.nix b/doc/default.nix
> @@ -95,6 +117,7 @@ in pkgs.stdenv.mkDerivation {
>    name = "nixpkgs-manual";
>  
>    nativeBuildInputs = with pkgs; [
> +    checkManpageUrls

Thinking about this some more, this sure is impure, so I don't think the real docs derivation should be "tainted" by this. So I'd suggest to put this in `passthru.tests.checkManpageUrls` instead. The github workflow to build the manual can then be adjusted to additionally build this attribute:

```diff
diff --git a/.github/workflows/manual-nixpkgs.yml b/.github/workflows/manual-nixpkgs.yml
index d10b5b9bb701..8d4e68d525cd 100644
--- a/.github/workflows/manual-nixpkgs.yml
+++ b/.github/workflows/manual-nixpkgs.yml
@@ -29,4 +29,4 @@ jobs:
           name: nixpkgs-ci
           signingKey: '${{ secrets.CACHIX_SIGNING_KEY }}'
       - name: Building Nixpkgs manual
-        run: NIX_PATH=nixpkgs=$(pwd) nix-build --option restrict-eval true pkgs/top-level/release.nix -A manual
+        run: NIX_PATH=nixpkgs=$(pwd) nix-build --option restrict-eval true pkgs/top-level/release.nix -A manual -A manual.checkManpageUrls
```
