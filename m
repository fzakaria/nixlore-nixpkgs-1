From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages: clean up broken packages' configuration
Date: Fri, 14 Feb 2025 00:11:33 +0000
Message-ID: <381864.rc1955375765@nixpkgs.nixlore.dev>
In-Reply-To: <381864.patch.9366c9576878@nixpkgs.nixlore.dev>
References: <381864@nixpkgs.nixlore.dev> <381864.patch.9366c9576878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381864#discussion_r1955375765
X-GitHub-Login: sternenseemann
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

Did you check whether this marks any packages under `elmPackages` as broken by accident? I'm not sure off the top of my head if `configuration-common.nix` gets applied there.
