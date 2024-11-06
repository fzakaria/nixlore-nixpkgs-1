From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Wed, 06 Nov 2024 12:45:03 +0000
Message-ID: <303849.rc1830960515@nixpkgs.nixlore.dev>
In-Reply-To: <303849.rc1830954097@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev> <303849.rc1830954097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#discussion_r1830960515
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -176,62 +176,80 @@ let
> [...]
> +    # Nested pkgsCross doesn't make sense fundamentally, because it replaces
> +    # the full crossSystem argument, thus starting "from scratch".
> +    createPackageSet = name: { overlays ? [], ... }@args:
> +      nixpkgsFun (args // {
> +        overlays = [
> +          (self: super: {
> +            "${name}" = super;
> +            pkgsCross = throw "Nested pkgsCross not allowed.";

Yeah, that commit is certainly just meant to be a starter for discussion.

I don't think it's well-defined semantically, though. I would consider `pkgsCross.mingwW64.pkgsCross.mingwW64.hello` to mean.. cross-compile a build environment to mingw and then use that to cross-compile `hello` to mingw or something like that.

You could even assume two `pkgsCross` could be related to build / host / target distinctions. Which is just not the case.
