From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages: clean up broken packages' configuration
Date: Fri, 14 Feb 2025 17:59:37 +0000
Message-ID: <381864.rc1956533830@nixpkgs.nixlore.dev>
In-Reply-To: <381864.rc1955375765@nixpkgs.nixlore.dev>
References: <381864@nixpkgs.nixlore.dev> <381864.rc1955375765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381864#discussion_r1956533830
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -950,18 +950,6 @@ self: super: {
> [...]
> -  elm-compiler = markBroken super.elm-compiler;
> -  elm-get = markBroken super.elm-get;
> -  elm-make = markBroken super.elm-make;
> -  elm-package = markBroken super.elm-package;
> -  elm-reactor = markBroken super.elm-reactor;
> -  elm-repl = markBroken super.elm-repl;
> -  elm-server = markBroken super.elm-server;
> -  elm-yesod = markBroken super.elm-yesod;

Any test that I would have done would have been pointless.. because I forgot to regenerate haskell-packages.nix. Did that now. It doesn't seem like that introduces any breakage in `elmPackages`, but I only tested eval for `elmPackages.elm` and a few other random pacakges. The packages mentioned here are not part of `elmPackages` either, so.. I don't think this will be a problem.
