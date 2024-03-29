From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository field
Date: Fri, 29 Mar 2024 14:23:54 +0000
Message-ID: <294347.rc1544571906@nixpkgs.nixlore.dev>
In-Reply-To: <294347.patch.7e1443abbba9@nixpkgs.nixlore.dev>
References: <294347@nixpkgs.nixlore.dev> <294347.patch.7e1443abbba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294347#discussion_r1544571906
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -444,7 +448,29 @@ let
> [...]
> -    {
> +    optionalAttrs (attrs ? src.meta.homepage || attrs ? srcs && isList attrs.srcs && any (src: src ? meta.homepage) attrs.srcs) {
> +      # should point to an http-browsable source tree, if available.
> +      # fetchers like fetchFromGitHub set it automatically.
> +      # this could be handled a lot easier if we nulled it instead
> +      # of having it be undefined, but that wouldn't match the
> +      # other attributes.
> +      repository = let

https://github.com/NixOS/nixpkgs/pull/294347/checks?check_run_id=23126772321
performance shows a 4% increase in gc heap usage.
trying a version which doesn't create a list just to remove it for most cases.
https://github.com/NixOS/nixpkgs/pull/300006
