From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository field
Date: Fri, 29 Mar 2024 15:08:29 +0000
Message-ID: <294347.rc1544605941@nixpkgs.nixlore.dev>
In-Reply-To: <294347.rc1544571906@nixpkgs.nixlore.dev>
References: <294347@nixpkgs.nixlore.dev> <294347.rc1544571906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294347#discussion_r1544605941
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

doesn't seem to make much of a difference and not clear how noisy the numbers are. can keep this version.
@lolbinarycat can you squash the commits and then i will merge.
thx.
