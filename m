From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository field
Date: Tue, 26 Mar 2024 17:25:12 +0000
Message-ID: <294347.rc1539779566@nixpkgs.nixlore.dev>
In-Reply-To: <294347.rc1526925473@nixpkgs.nixlore.dev>
References: <294347@nixpkgs.nixlore.dev> <294347.rc1526925473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294347#discussion_r1539779566
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -444,7 +445,14 @@ let
> [...]
> +    lib.attrsets.optionalAttrs (attrs ? src.meta.homepage) {
> +      # should point to an http-browsable source tree, if available.
> +      # fetchers like fetchFromGitHub set it automatically.
> +      # this could be handled a lot easier if we nulled it instead
> +      # of having it be undefined, but that wouldn't match the
> +      # other attributes.
> +      repository = attrs.src.meta.homepage;
> +    } // {

fair enough.
