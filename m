From: "Jo-Blade" <Jo-Blade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] glycin-loaders: replace `glycinPathsPatch` with setup hook
Date: Thu, 21 Aug 2025 08:05:58 +0000
Message-ID: <364572.rc2290244704@nixpkgs.nixlore.dev>
In-Reply-To: <364572.rc2290115310@nixpkgs.nixlore.dev>
References: <364572@nixpkgs.nixlore.dev> <364572.rc2290115310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364572#discussion_r2290244704
X-GitHub-Login: Jo-Blade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authenticator/package.nix b/pkgs/by-name/au/authenticator/package.nix
> @@ -78,8 +77,6 @@ stdenv.mkDerivation (finalAttrs: {
>      gappsWrapperArgs+=(
>        # vp8enc preset
>        --prefix GST_PRESET_PATH : "${gst_all_1.gst-plugins-good}/share/gstreamer-1.0/presets"
> -      # See https://gitlab.gnome.org/sophie-h/glycin/-/blob/0.1.beta.2/glycin/src/config.rs#L44
> -      --prefix XDG_DATA_DIRS : "${glycin-loaders}/share"

To be honest, I can't help a lot because I don't really understand what glycin-loaders do and I have no knowledge about gstreamer and Linux camera stack.
I've done this merge request because I was unable to view QR code in the app, so If you can see QR code and add new provider via QR code, then it looks good to me.

For my initial merge request I just copied the entire preFixup of the "snapshot" package, because it looks to use the same technical stack. It is likely there is some useless lines of code by doing so.

If it works without, I think you can remove this line
