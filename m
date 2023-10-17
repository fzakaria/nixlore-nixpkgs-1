From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/php: `phpDrv` in `nativeBuildInputs`
Date: Tue, 17 Oct 2023 09:25:14 +0000
Message-ID: <261595.rc1361803046@nixpkgs.nixlore.dev>
In-Reply-To: <261595.patch.e7076170f049@nixpkgs.nixlore.dev>
References: <261595@nixpkgs.nixlore.dev> <261595.patch.e7076170f049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261595#discussion_r1361803046
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/build-composer-project.nix b/pkgs/build-support/php/build-composer-project.nix
> @@ -17,11 +17,11 @@ let
> [...]
>          composer
>          composer-local-repo-plugin
> +        phpDrv
>          phpDrv.composerHooks.composerInstallHook
>        ];
>  
>        buildInputs = (previousAttrs.buildInputs or [ ]) ++ [
> -        phpDrv

I would also change the previous line to:

```nix
buildInputs = previousAttrs.buildInputs or [ ];
```
