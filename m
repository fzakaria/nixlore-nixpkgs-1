From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: add text-to-speech
Date: Tue, 16 Jan 2024 11:40:08 +0000
Message-ID: <281258.rc1453308946@nixpkgs.nixlore.dev>
In-Reply-To: <281258.patch.3eb1022a976d@nixpkgs.nixlore.dev>
References: <281258@nixpkgs.nixlore.dev> <281258.patch.3eb1022a976d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281258#discussion_r1453308946
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
> @@ -138,7 +140,8 @@ stdenv.mkDerivation (finalAttrs: {
>        makeWrapper ${electron}/bin/electron $out/bin/vencorddesktop \
>          --prefix LD_LIBRARY_PATH : ${libPath} \
>          --add-flags $out/opt/Vesktop/resources/app.asar \
> -        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
> +        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
> +        ${lib.strings.optionalString withTTS "--add-flags \"--enable-speech-dispatcher\""}

I feel like the backslash at the end of the Wayland flag is a bit ugly. Perhaps you can move this optional flag between one line up and have the backslash as part of the `optionalString`

Also, a small nitpick: Apparently you should just use `lib.optionalString`. The namespaces within `lib` are just an implementation detail
