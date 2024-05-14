From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/rke2: add rke2 service
Date: Tue, 14 May 2024 19:07:50 +0000
Message-ID: <308090.rc1600523801@nixpkgs.nixlore.dev>
In-Reply-To: <308090.patch.a642efcdab14@nixpkgs.nixlore.dev>
References: <308090@nixpkgs.nixlore.dev> <308090.patch.a642efcdab14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308090#discussion_r1600523801
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/rke2/default.nix b/nixos/modules/services/cluster/rke2/default.nix
> @@ -0,0 +1,317 @@
> [...]
> +            #! ${pkgs.runtimeShell}
> +            set -x
> +            ! /run/current-system/systemd/bin/systemctl is-enabled --quiet nm-cloud-setup.service
> +          '')
> +          "-${pkgs.kmod}/bin/modprobe br_netfilter"
> +          "-${pkgs.kmod}/bin/modprobe overlay"
> +        ];
> +        ExecStart = concatStringsSep " \\\n  " (

Using lib.escapeShellArgs would make it more resilient to escaping issues
