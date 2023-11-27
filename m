From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Mon, 27 Nov 2023 20:13:06 +0000
Message-ID: <269551.rc1406692397@nixpkgs.nixlore.dev>
In-Reply-To: <269551.rc1406679726@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev> <269551.rc1406679726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#discussion_r1406692397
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

What would you recommend using instead? We need to clean up after ourselves here, and tmpfiles doesn't do that.
