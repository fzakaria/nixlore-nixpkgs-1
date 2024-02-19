From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] budgie.budgie-control-center: 1.3.0 -> 1.4.0
Date: Mon, 19 Feb 2024 13:00:37 +0000
Message-ID: <289788.rc1494516862@nixpkgs.nixlore.dev>
In-Reply-To: <289788.patch.a4b8c1c95281@nixpkgs.nixlore.dev>
References: <289788@nixpkgs.nixlore.dev> <289788.patch.a4b8c1c95281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289788#discussion_r1494516862
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/budgie/budgie-control-center/default.nix b/pkgs/desktops/budgie/budgie-control-center/default.nix
> @@ -101,14 +102,13 @@ stdenv.mkDerivation rec {
> [...]
>      gnome.adwaita-icon-theme
>      gnome.cheese
>      gnome.gnome-bluetooth_1_0
>      gnome.gnome-remote-desktop
>      gnome.gnome-settings-daemon
>      gnome.gnome-user-share
> -    gnome.mutter
> +    magpie

Both are not needed to build b-c-c I imagine, I think we add mutter here mostly because wrapGAppsHook can pick up `/nix/store/2b1pi24s7nfrmpsdwp80m98yh3mqkylp-mutter-45.4/share/gsettings-schemas/mutter-45.4` so gsettings stuff works because the packages is properly wrapped instead of `NIX_GSETTINGS_OVERRIDES_DIR` is set (magpie does not provide those gsettings-schemas right now)
