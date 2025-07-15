From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cachix: reduce closure from 166M to 153M
Date: Tue, 15 Jul 2025 20:17:10 +0000
Message-ID: <425553.rc2208572992@nixpkgs.nixlore.dev>
In-Reply-To: <425553.rc2208558147@nixpkgs.nixlore.dev>
References: <425553@nixpkgs.nixlore.dev> <425553.rc2208558147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425553#discussion_r2208572992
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

> `addBuildTool` is only a build time dependency, it doesn't propagate to runtime.

I understand that. But assume you're on a system running `lix` - and you're trying to *build* cachix. With the change as proposed right now, you will have to build nix twice, once for the build tool and once for the runtime dep. Previously they were both the same, so you only needed to build it once.

If the build time dep has the same override, you will be back to that original behavior of building nix only once.
