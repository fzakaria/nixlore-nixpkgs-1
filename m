From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/juicefs: init
Date: Sun, 01 Dec 2024 20:44:07 +0000
Message-ID: <355879.rc1865009922@nixpkgs.nixlore.dev>
In-Reply-To: <355879.patch.bdeaa25c1744@nixpkgs.nixlore.dev>
References: <355879@nixpkgs.nixlore.dev> <355879.patch.bdeaa25c1744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355879#discussion_r1865009922
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/juicefs.nix b/nixos/modules/services/network-filesystems/juicefs.nix
> @@ -0,0 +1,200 @@
> [...]
> +
> +          # Mount the volume
> +          ExecStart = pkgs.writeShellScript "juicefs-mount-${name}" ''
> +            set -e
> +            ${cfg.package}/bin/juicefs mount \
> +              ${volume.metaUrl} \
> +              ${volume.mountPoint} \
> +              --background \

Can't we just let systemd handle service without it needing to daemonize? This would proably require dropping this line and the `Type = "forking";` above.
