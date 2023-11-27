From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Mon, 27 Nov 2023 21:09:41 +0000
Message-ID: <269551.rc1406748355@nixpkgs.nixlore.dev>
In-Reply-To: <269551.rc1406679726@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev> <269551.rc1406679726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#discussion_r1406748355
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/ldso.nix b/nixos/modules/config/ldso.nix
> @@ -0,0 +1,69 @@
> [...]
> +  config = {
> +    assertions = [
> +      { assertion = isNull config.environment.ldso32 || pkgs.stdenv.isx86_64;
> +        message = "Option environment.ldso32 currently only works on x86_64.";
> +      }
> +    ];
> +
> +    system.activationScripts = mkMerge [

`r` rules log errors on non-empty directories, so we're stuck choosing between leaving empty `/lib` and `/lib64` lying around if disabled, throwing spurious errors if disabled, or making a oneshot service to manage the links.

Between those, I think it's probably best to leave the empty dirs around.
