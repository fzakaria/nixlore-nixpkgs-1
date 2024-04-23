From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vesktop: add --enable-wayland-ime flag to NIXOS_OZONE_WL
Date: Tue, 23 Apr 2024 17:40:11 +0000
Message-ID: <306310.rc1576646996@nixpkgs.nixlore.dev>
In-Reply-To: <306310.rc1576516668@nixpkgs.nixlore.dev>
References: <306310@nixpkgs.nixlore.dev> <306310.rc1576516668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306310#discussion_r1576646996
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
> @@ -128,6 +129,7 @@ stdenv.mkDerivation (finalAttrs: {
>        makeWrapper ${electron}/bin/electron $out/bin/vesktop \
>          --add-flags $out/opt/Vesktop/resources/app.asar \
>          ${lib.optionalString withTTS "--add-flags \"--enable-speech-dispatcher\""} \
> +        ${lib.optionalString withWaylandIME "--add-flags \"--enable-wayland-ime\""} \
>          --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"

I would agree this should be bundled with our other NIXOS_OZONE_WL options, as on X11 I think this would be enabled by default regardless. But at the very least, an option should be true by default; there is no realistic overhead with it enabled and we have precedent for this in `withTTS`'s default
