From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cachix: reduce closure from 166M to 153M
Date: Wed, 16 Jul 2025 09:02:16 +0000
Message-ID: <425553.rc2209736118@nixpkgs.nixlore.dev>
In-Reply-To: <425553.patch.9a9dcb276c18@nixpkgs.nixlore.dev>
References: <425553@nixpkgs.nixlore.dev> <425553.patch.9a9dcb276c18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425553#discussion_r2209736118
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -638,10 +638,10 @@ with haskellLib;
> [...]
>          lib.pipe
>            (super.cachix.override {
> -            nix = self.hercules-ci-cnix-store.nixPackage;
> +            nix = self.hercules-ci-cnix-store.nixPackage.override { withAWS = false; };
>            })
>            [
> -            (addBuildTool self.hercules-ci-cnix-store.nixPackage)
> +            (addBuildTool self.hercules-ci-cnix-store.nixPackage.override { withAWS = false; })

```suggestion
            (addBuildTool (self.hercules-ci-cnix-store.nixPackage.override { withAWS = false; }))
```

Eval fails, probably because of this?

Maybe it makes sense to move this to a let block, so that it will never accidentally be changed in only one place at a time.
