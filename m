From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trakkr: init at 0.1.7
Date: Mon, 07 Jul 2025 19:01:15 +0000
Message-ID: <386708.rc2190832565@nixpkgs.nixlore.dev>
In-Reply-To: <386708.patch.904acfbdefdd@nixpkgs.nixlore.dev>
References: <386708@nixpkgs.nixlore.dev> <386708.patch.904acfbdefdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386708#discussion_r2190832565
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trakkr/package.nix b/pkgs/by-name/tr/trakkr/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +    export TRAKKR_CUSTOM_JOURNAL_LOCATION="\$TRAKKR_CUSTOM_JOURNAL_LOCATION"
> +
> +    '${electron_36}/bin/electron' $out/share/lib/Trakkr/resources/app.asar \
> +      \''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}} \
> +      --disable-gpu \
> +      --disable-gpu-rendering \
> +      \$@
> +    EOF

I think we should extract this into a separate shell script that is then being called by a wrapper. We can use `writeShellApplication` which would lint the script using ShellCheck

See `winbox4` for an example:

Wrapper: https://github.com/NixOS/nixpkgs/blob/1fd8bada0b6117e6c7eb54aad5813023eed37ccb/pkgs/by-name/wi/winbox4/build-from-zip.nix#L61 (in this case you probably want to call `makeWrapper` directly with electron and use `--add-flags`

Script: https://github.com/NixOS/nixpkgs/blob/1fd8bada0b6117e6c7eb54aad5813023eed37ccb/pkgs/by-name/wi/winbox4/build-from-zip.nix#L77
