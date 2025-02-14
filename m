From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages: clean up broken packages' configuration
Date: Fri, 14 Feb 2025 18:19:25 +0000
Message-ID: <381864.rc1956557501@nixpkgs.nixlore.dev>
In-Reply-To: <381864.rc1955375765@nixpkgs.nixlore.dev>
References: <381864@nixpkgs.nixlore.dev> <381864.rc1955375765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381864#discussion_r1956557501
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

The CI job says "no removed packages", whereas before, when I didn't regenerate haskell-packages.nix, it had a few added packages listed. This was because I removed the broken marker in configuration-common, but didn't add it back in haskell-packages.nix, yet.

I think this should be alright.
