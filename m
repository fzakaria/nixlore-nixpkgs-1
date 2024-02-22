From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proj-data: add proj-data package and integration support
Date: Thu, 22 Feb 2024 19:53:53 +0000
Message-ID: <290643.rc1499861961@nixpkgs.nixlore.dev>
In-Reply-To: <290643.patch.74783d86d138@nixpkgs.nixlore.dev>
References: <290643@nixpkgs.nixlore.dev> <290643.patch.74783d86d138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290643#discussion_r1499861961
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/proj/default.nix b/pkgs/development/libraries/proj/default.nix
> @@ -62,10 +62,27 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    proj = callPackage ./tests.nix { proj = finalAttrs.finalPackage; };
> -  };
> +  passthru =
> +    let
> +      proj = finalAttrs.finalPackage;
> +    in
> +    {
> +      withProjData = gridPackages:

Don't most packages implement optional add-ons as parameters to `default.nix`? That is, rather than installing `pkgs.foo.overrides.withBar` I'd install `(pkgs.foo.override { withBar = true; })`. See for example [1](https://discourse.nixos.org/t/pass-arguments-to-nixpkgs-package/29756), [2](https://discourse.nixos.org/t/how-to-use-package-specific-settings/30008).
