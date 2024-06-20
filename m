From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/hardware/undervolt: Fix several issues
Date: Thu, 20 Jun 2024 17:21:37 +0000
Message-ID: <320288.rc1647907008@nixpkgs.nixlore.dev>
In-Reply-To: <320288.patch.a9507243728e@nixpkgs.nixlore.dev>
References: <320288@nixpkgs.nixlore.dev> <320288.patch.a9507243728e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320288#discussion_r1647907008
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/undervolt.nix b/nixos/modules/services/hardware/undervolt.nix
> @@ -161,6 +173,11 @@ in
>    };
>  
>    config = mkIf cfg.enable {
> +    assertions = [ {
> +      assertion = !hasCliArgs;
> +      message = "At least one undervolt parameter must be set to enable service.undervolt";

This message is insufficient; we should specify which flags are needed for this config to be considered valid.
