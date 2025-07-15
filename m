From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cachix: reduce closure from 166M to 153M
Date: Tue, 15 Jul 2025 20:12:33 +0000
Message-ID: <425553.rc2208562627@nixpkgs.nixlore.dev>
In-Reply-To: <425553.rc2208558147@nixpkgs.nixlore.dev>
References: <425553@nixpkgs.nixlore.dev> <425553.rc2208558147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425553#discussion_r2208562627
X-GitHub-Login: domenkozar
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

`addBuildTool` is only a build time dependency, it doesn't propagate to runtime.

We're linking against `nix` to be able to use store operations using Cachix, so we can't use CLI (because it does not expose the api we need).
