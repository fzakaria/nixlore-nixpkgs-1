From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] glycin-loaders: replace `glycinPathsPatch` with setup hook
Date: Thu, 21 Aug 2025 07:17:35 +0000
Message-ID: <364572.rc2290115310@nixpkgs.nixlore.dev>
In-Reply-To: <364572.patch.16ab70a3858a@nixpkgs.nixlore.dev>
References: <364572@nixpkgs.nixlore.dev> <364572.patch.16ab70a3858a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364572#discussion_r2290115310
X-GitHub-Login: getchoo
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

This was added in https://github.com/NixOS/nixpkgs/pull/362980...but I can't actually find any mention of it as a dependency even for that version. Not that it *could* even work, since the (non-existent) `glycin` crate itself was going unpatched

I added a new provider via a QR code and was able to view QR codes in the app, so I think this was just incorrect? Am I missing something @Jo-Blade?
