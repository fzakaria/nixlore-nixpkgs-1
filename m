From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/gnome-remote-desktop:_add_package_to_envi?= =?utf-8?q?ronment.systemPackages=E2=80=A6?=
Date: Wed, 03 Apr 2024 15:15:23 +0000
Message-ID: <301246.rc1549953941@nixpkgs.nixlore.dev>
In-Reply-To: <301246.patch.be22f7c8d7bb@nixpkgs.nixlore.dev>
References: <301246@nixpkgs.nixlore.dev> <301246.patch.be22f7c8d7bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301246#discussion_r1549953941
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome/gnome-remote-desktop.nix b/nixos/modules/services/desktops/gnome/gnome-remote-desktop.nix
> @@ -26,8 +26,20 @@ with lib;
> [...]
> +    services.dbus.packages = [ pkgs.gnome.gnome-remote-desktop ];
> +
> +    environment.systemPackages = [ pkgs.gnome.gnome-remote-desktop ];
>  
>      systemd.packages = [ pkgs.gnome.gnome-remote-desktop ];
>      systemd.tmpfiles.packages = [ pkgs.gnome.gnome-remote-desktop ];
> +
> +    users = {

Hmm, I thought it would be [automatically set up](https://gitlab.gnome.org/GNOME/gnome-remote-desktop/-/blob/4a38fbf63f9581a7910fe0db21709ac92c643ea3/data/gnome-remote-desktop-sysusers.conf.in#L1) but looks like it is still experimental in NixOS and disabled by default:

https://github.com/NixOS/nixpkgs/blob/383dbcec8c6d03c35a91f93e9e90c7980b9de025/nixos/modules/system/boot/systemd/sysusers.nix#L75
