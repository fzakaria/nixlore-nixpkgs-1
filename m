From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/sysctl: Harden default options
Date: Wed, 22 May 2024 18:34:02 +0000
Message-ID: <312056.rc1610471690@nixpkgs.nixlore.dev>
In-Reply-To: <312056.rc1605983831@nixpkgs.nixlore.dev>
References: <312056@nixpkgs.nixlore.dev> <312056.rc1605983831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312056#discussion_r1610471690
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/sysctl.nix b/nixos/modules/config/sysctl.nix
> @@ -34,14 +33,373 @@ in
> [...]
> +            default = 0;
> +          };
> +
> +          "kernel.ctrl-alt-del" = mkOption {
> +            type = types.nullOr types.bool;
> +            description = "Enable the Ctrl-Alt-Del key combination to trigger a kernel reboot.";
> +            # This is a security risk, as it allows users to reboot the system without authentication
> +            default = false;

On NixOS w/ `systemd`, C-A-Del triggers `/etc/systemd/system/ctrl-alt-del.target`.
