From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cachix: reduce closure from 166M to 153M
Date: Tue, 15 Jul 2025 20:10:26 +0000
Message-ID: <425553.rc2208558147@nixpkgs.nixlore.dev>
In-Reply-To: <425553.patch.9a9dcb276c18@nixpkgs.nixlore.dev>
References: <425553@nixpkgs.nixlore.dev> <425553.patch.9a9dcb276c18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425553#discussion_r2208558147
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -638,7 +638,7 @@ with haskellLib;
>        (
>          lib.pipe
>            (super.cachix.override {
> -            nix = self.hercules-ci-cnix-store.nixPackage;
> +            nix = self.hercules-ci-cnix-store.nixPackage.override { withAWS = false; };
>            })
>            [
>              (addBuildTool self.hercules-ci-cnix-store.nixPackage)

Seems like there's two different `nixPackage` (one with override, the other without) here. So for building, this actually increases the closure size, right? So at the minimum, the one in `addBuildTool` should be the same?

In general, the most reduction in closure size could be achieved, I guess, if cachix wouldn't pull another nix derivation as dependency at all, but just use the host's? Is that possible?
