From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/hardware/undervolt: Fix several issues
Date: Thu, 20 Jun 2024 16:24:18 +0000
Message-ID: <320288.rc1647839710@nixpkgs.nixlore.dev>
In-Reply-To: <320288.patch.a9507243728e@nixpkgs.nixlore.dev>
References: <320288@nixpkgs.nixlore.dev> <320288.patch.a9507243728e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320288#discussion_r1647839710
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/undervolt.nix b/nixos/modules/services/hardware/undervolt.nix
> @@ -161,11 +173,16 @@ in
> [...]
> +    } ];
> +
>      hardware.cpu.x86.msr.enable = true;
>  
>      environment.systemPackages = [ cfg.package ];
>  
> -    systemd.services.undervolt = {
> +    systemd.services.undervolt = mkIf hasCliArgs {

nit: after an assertion is added, there is not need to check `mkIf hasCliArgs` again.
