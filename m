From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add systemd-resolved when `boot.initrd.systemd.network` is enabled
Date: Fri, 05 Apr 2024 08:08:41 +0000
Message-ID: <301142.rc1553157061@nixpkgs.nixlore.dev>
In-Reply-To: <301142.patch.4841349d1259@nixpkgs.nixlore.dev>
References: <301142@nixpkgs.nixlore.dev> <301142.patch.4841349d1259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301142#discussion_r1553157061
X-GitHub-Login: ElvishJerricco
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

The upstream unit file has `WantedBy=sysinit.target`, so we should probably do the same. Same goes for the stage 2 unit, really.
