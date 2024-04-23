From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vesktop: add --enable-wayland-ime flag to NIXOS_OZONE_WL
Date: Tue, 23 Apr 2024 16:03:32 +0000
Message-ID: <306310.rc1576516668@nixpkgs.nixlore.dev>
In-Reply-To: <306310.patch.3d2f4980b76a@nixpkgs.nixlore.dev>
References: <306310@nixpkgs.nixlore.dev> <306310.patch.3d2f4980b76a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306310#discussion_r1576516668
X-GitHub-Login: Aleksanaa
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

Maybe add it here? Does `--enable-wayland-ime` bring any overhead to people not using an IME?
