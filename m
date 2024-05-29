From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabal-install: Fix for justStaticExecutables
Date: Wed, 29 May 2024 15:37:10 +0000
Message-ID: <315460.rc1619104829@nixpkgs.nixlore.dev>
In-Reply-To: <315460.patch.2eef4baff557@nixpkgs.nixlore.dev>
References: <315460@nixpkgs.nixlore.dev> <315460.patch.2eef4baff557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315460#discussion_r1619104829
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -56,7 +56,18 @@ self: super: {
> [...]
> +        in overrideCabal (old: {
> +            postInstall = ''
> +              ${old.postInstall or ""}
> +              remove-references-to -t ${scope.ghc} "$out/bin/.cabal-wrapped"
> +              remove-references-to -t ${scope.HTTP} "$out/bin/.cabal-wrapped"
> +              remove-references-to -t ${scope.Cabal} "$out/bin/.cabal-wrapped"
> +            '';
> +          }) cabal-install;

Is there a cleaner way to do this?
