From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/gnome-remote-desktop:_add_package_to_envi?= =?utf-8?q?ronment.systemPackages=E2=80=A6?=
Date: Wed, 03 Apr 2024 16:55:07 +0000
Message-ID: <301246.rc1550113844@nixpkgs.nixlore.dev>
In-Reply-To: <301246.rc1549953941@nixpkgs.nixlore.dev>
References: <301246@nixpkgs.nixlore.dev> <301246.rc1549953941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301246#discussion_r1550113844
X-GitHub-Login: amaxine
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

I don't think that has any effect beyond being built with necessary support, same as homed support always being compiled in but not on by default - but I'd prefer if maybe someone who maintains systemd in nix could weigh in.

Maybe for now it's enough to just add a comment in the module saying that the package provides a sysusers.d file we should switch to one day.
