From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Fri, 10 Oct 2025 13:11:18 +0000
Message-ID: <421125.rc2420105840@nixpkgs.nixlore.dev>
In-Reply-To: <421125.rc2419953123@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev> <421125.rc2419953123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#discussion_r2420105840
X-GitHub-Login: h0nIg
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

it was based on https://nixos.wiki/wiki/Enterprise where someone may overwrite fetchurl. If you do not see it necessary, i will remove it
