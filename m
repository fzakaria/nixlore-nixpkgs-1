From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Fri, 10 Oct 2025 12:44:52 +0000
Message-ID: <421125.rc2419953123@nixpkgs.nixlore.dev>
In-Reply-To: <421125.patch.028af7c17dac@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev> <421125.patch.028af7c17dac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#discussion_r2419953123
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
> @@ -155,12 +167,17 @@ lib.makeOverridable (
> [...]
>        // {
>          inherit name;
> +
> +        # fetchurl / fetchzip is not a function, but fetchurlBoot is - ensure that the parameter is accepted and passed through
> +        ${
> +          if (!builtins.isFunction fetcher || (builtins.functionArgs fetcher) ? meta) then "meta" else null
> +        } =
> +          newMeta;

Looking at this one more time, I noticed that `fetcher` here is either `fetchzip` or `fetchgit`, both of which are not plain functions. `fetchurl` is not used anywhere here. I don't think we need this change after all.
