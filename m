From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] telegram-desktop: port derivation improvements from kotatogram-desktop
Date: Sat, 02 Nov 2024 17:36:40 +0000
Message-ID: <352359.rc1826606997@nixpkgs.nixlore.dev>
In-Reply-To: <352359.rc1826606094@nixpkgs.nixlore.dev>
References: <352359@nixpkgs.nixlore.dev> <352359.rc1826606094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352359#discussion_r1826606997
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
> @@ -88,16 +72,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  dontWrapQtApps = true;
> +
> +  # Wrapping the inside of the app bundles, avoiding double-wrapping
> +  dontWrapQtApps = stdenv.hostPlatform.isDarwin;
> +
> +  qtWrapperArgs = lib.optionals (stdenv.hostPlatform.isLinux && withWebKitGTK) [
> +    ''"''${gappsWrapperArgs[@]}"''
> +  ];

`GIO_EXTRA_MODULES` is not set in the final wrapper, but is present before this pr.
