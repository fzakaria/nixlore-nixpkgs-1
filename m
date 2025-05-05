From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installation-cd-graphical-base: disable hyper-v guest on exotic platforms
Date: Mon, 05 May 2025 02:48:05 +0000
Message-ID: <403737.rc2072790729@nixpkgs.nixlore.dev>
In-Reply-To: <403737.patch.cd16ea241cb3@nixpkgs.nixlore.dev>
References: <403737@nixpkgs.nixlore.dev> <403737.patch.cd16ea241cb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403737#discussion_r2072790729
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
> @@ -32,7 +32,8 @@
>    services.spice-vdagentd.enable = true;
>    services.qemuGuest.enable = true;
>    virtualisation.vmware.guest.enable = pkgs.stdenv.hostPlatform.isx86;
> -  virtualisation.hypervGuest.enable = true;
> +  virtualisation.hypervGuest.enable =

```suggestion
  # https://github.com/torvalds/linux/blob/00b827f0cffa50abb6773ad4c34f4cd909dae1c8/drivers/hv/Kconfig#L7-L8
  virtualisation.hypervGuest.enable =
```
