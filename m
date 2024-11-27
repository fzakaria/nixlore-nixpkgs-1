From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: backport upstream fix for static builds
Date: Wed, 27 Nov 2024 03:40:17 +0000
Message-ID: <359466.rc1859790623@nixpkgs.nixlore.dev>
In-Reply-To: <359466.rc1859774762@nixpkgs.nixlore.dev>
References: <359466@nixpkgs.nixlore.dev> <359466.rc1859774762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359466#discussion_r1859790623
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audit/package.nix b/pkgs/by-name/au/audit/package.nix
> @@ -25,6 +25,14 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-1dG11Q7kotDReHW8aua9an1bNNlVfqhHo5+uxTH6qgo=";
>    };
>  
> +  patches = [
> +    (fetchpatch {

I think it would be more polite to just [link the document you’re copying from](https://github.com/jtojnar/nixpkgs-hammering/blob/922ec48e954235772735191acc9f2cefeb7b6604/explanations/missing-patch-comment.md) rather than pasting the whole thing on a PR by a committer of many years’ experience, especially when the majority of it is irrelevant in this case. (BTW, the advice about being able to get stable commit URLs for PRs is incorrect, as Alyssa has pointed out on numerous PRs in the past :) )

(Personally I think a good patch name, like a good variable name, is adequate documentation when the comment would simply restate the name. Admittedly `static.patch` is not the most verbose, but I think there is no ambiguity about what a patch named `static.patch` is there for. Patches with an opaque URL, no comment, and no filename are a much bigger issue though, of course.)
