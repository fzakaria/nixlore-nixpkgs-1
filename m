From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Mon, 27 Nov 2023 20:30:28 +0000
Message-ID: <269551.rc1406709595@nixpkgs.nixlore.dev>
In-Reply-To: <269551.rc1406679726@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev> <269551.rc1406679726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#discussion_r1406709595
X-GitHub-Login: nikstur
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

See what we did with the suid wrappers here: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/wrappers/default.nix#L278C9-L278C9

You probably don't have to run this service so early though. `wantedBy = [ "multi-user.target" ];` is probably fine.
