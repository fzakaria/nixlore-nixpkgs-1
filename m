From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: Request reviews from changed package maintainers
Date: Wed, 18 Dec 2024 06:51:59 +0000
Message-ID: <366046.rc1889707041@nixpkgs.nixlore.dev>
In-Reply-To: <366046.patch.b9d800d46814@nixpkgs.nixlore.dev>
References: <366046@nixpkgs.nixlore.dev> <366046.patch.b9d800d46814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366046#discussion_r1889707041
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/utils.nix b/ci/eval/compare/utils.nix
> @@ -52,12 +56,12 @@ rec {
> [...]
>        [
> -        { name = "hello"; platform = "aarch64-linux"; }
> -        { name = "hello"; platform = "x86_64-linux"; }
> -        { name = "hello"; platform = "aarch64-darwin"; }
> -        { name = "hello"; platform = "x86_64-darwin"; }
> -        { name = "bye"; platform = "aarch64-darwin"; }
> -        { name = "bye"; platform = "x86_64-darwin"; }
> +        { name = "hello"; platform = "aarch64-linux"; packagePath = [ ... ]; }

This also needs to be changed in the documentation of `groupByPlatform` and `groupByKernel`.
Maybe you can just add `...` instead:
`{ name = "hello"; platform = "aarch64-linux"; }` --> `{ name = "hello"; platform = "aarch64-linux"; ... }`
