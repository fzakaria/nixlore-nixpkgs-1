From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/gnome-remote-desktop:_add_package_to_envi?= =?utf-8?q?ronment.systemPackages=E2=80=A6?=
Date: Wed, 03 Apr 2024 15:24:35 +0000
Message-ID: <301246.rc1549968801@nixpkgs.nixlore.dev>
In-Reply-To: <301246.rc1549953941@nixpkgs.nixlore.dev>
References: <301246@nixpkgs.nixlore.dev> <301246.rc1549953941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301246#discussion_r1549968801
X-GitHub-Login: Nanotwerp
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

Ooh, I didn't even know that NixOS even had that feature! Would you recommend that I swap out the manual user and group creation for `systemd.sysusers.enable = true`?

EDIT: Absolutely nevermind. I just experienced the scariest thing known to man after enabling `systemd.sysusers` while having mutableUsers disabled. All of my users were rendered useless and I couldn't login to any of them. Thank every god known to mankind for Nix generations. I should've listened when I heard it was experimental.
