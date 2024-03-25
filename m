From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {wayfire, wayfire-plugins-extra}: 0.8.0 -> 0.8.1; wayfirePlugins.{focus-request,wayfire-shadows,wwp-switcher}: init
Date: Mon, 25 Mar 2024 15:24:52 +0000
Message-ID: <296824.rc1537783306@nixpkgs.nixlore.dev>
In-Reply-To: <296824.patch.54b435377ca6@nixpkgs.nixlore.dev>
References: <296824@nixpkgs.nixlore.dev> <296824.patch.54b435377ca6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296824#discussion_r1537783306
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/wayfire-plugins-extra.nix b/pkgs/applications/window-managers/wayfire/wayfire-plugins-extra.nix
> @@ -52,12 +38,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      xcbutilwm
>      gtkmm3
>      gtk-layer-shell
>    ];
>  
> -  mesonFlags = [ "--sysconfdir /etc" ];
> +  mesonFlags = [
> +    # plugins in submodule, packaged individually

Since we no longer build these, can any of the `buildInputs` be cleaned up now?

e.g. I managed to remove `gtkmm3` and `gtk-layer-shell` after adding `cairo` `pango` `libGL` `wayland` `wayland-protocols`, the first 4 are required by wayfire and the last one needed by this package.

(~~Ugh, probably we should revisit `wayfire.pc` and check what should be propagated~~ out of scope for this PR and I actually don't know so ignore this)
