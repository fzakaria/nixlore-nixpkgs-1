From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add systemd-resolved when `boot.initrd.systemd.network` is enabled
Date: Fri, 05 Apr 2024 08:17:19 +0000
Message-ID: <301142.rc1553168978@nixpkgs.nixlore.dev>
In-Reply-To: <301142.rc1553155289@nixpkgs.nixlore.dev>
References: <301142@nixpkgs.nixlore.dev> <301142.rc1553155289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301142#discussion_r1553168978
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -2995,13 +2998,18 @@ let
>        systemd.sockets.systemd-networkd = {
>          wantedBy = [ "initrd.target" ];
>        };
> +      systemd.services.systemd-resolved = {
> +        wantedBy = ["initrd.target"];
> +        serviceConfig.ExecStartPre = "-+/bin/ln -s /run/systemd/resolve/resolv.conf /etc/resolv.conf";

I have no idea how to do it properly. It would be better for you to upstream this
