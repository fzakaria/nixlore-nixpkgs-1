From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] psysh: 0.11.21 -> 0.12.3 + build-support/php: update
Date: Fri, 03 May 2024 07:16:23 +0000
Message-ID: <308608.rc1588824696@nixpkgs.nixlore.dev>
In-Reply-To: <308608.patch.880bbde30785@nixpkgs.nixlore.dev>
References: <308608@nixpkgs.nixlore.dev> <308608.patch.880bbde30785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308608#discussion_r1588824696
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/build-composer-project.nix b/pkgs/build-support/php/build-composer-project.nix
> @@ -62,7 +62,7 @@ let
>          runHook postInstallCheck
>        '';
>  
> -      composerRepository = phpDrv.mkComposerRepository {
> +      composerRepository = phpDrv.mkComposerRepository ({

I would use `previousAttrs.composerRepository or phpDrv.mkComposerRepository …`. This looks more like `composerRepositoryArgs` and having different behaviour when passing it to `buildComposerProject` and to `overrideAttrs` would be confusing.
