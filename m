From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository field
Date: Fri, 15 Mar 2024 22:40:00 +0000
Message-ID: <294347.rc1526925473@nixpkgs.nixlore.dev>
In-Reply-To: <294347.patch.7e1443abbba9@nixpkgs.nixlore.dev>
References: <294347@nixpkgs.nixlore.dev> <294347.patch.7e1443abbba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294347#discussion_r1526925473
X-GitHub-Login: AndersonTorres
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

As I said before, we should not rely on setting this automatically.

Since you and @Aleksanaa are arguing for including this, it should be explicitly set by the package maintainer, never inferred.
