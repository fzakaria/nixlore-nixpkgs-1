From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/gnome-remote-desktop:_add_package_to_envi?= =?utf-8?q?ronment.systemPackages=E2=80=A6?=
Date: Wed, 03 Apr 2024 16:43:00 +0000
Message-ID: <301246.rc1550094692@nixpkgs.nixlore.dev>
In-Reply-To: <301246.rc1549953941@nixpkgs.nixlore.dev>
References: <301246@nixpkgs.nixlore.dev> <301246.rc1549953941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301246#discussion_r1550094692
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

> Would you recommend that I swap out the manual user and group creation for `systemd.sysusers.enable = true`?

Yeah, that could have unintended side-effects, as you found out. Stuff like this is usually better enabled top-down, rather than bottom up.

> Should user creation be conditional based on `sysusers` being enabled? Do we do that anywhere right now - and should we?

Not sure how it behaves when there are conflicts between `sysusers` and `users.users`. It might be a good idea to test it for future-proofing once the `sysusers.nix` functionality is enabled but not critical at the moment.
