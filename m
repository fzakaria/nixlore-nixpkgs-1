From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dayon: make deterministic and clean up
Date: Thu, 04 Jan 2024 09:57:29 +0000
Message-ID: <278532.rc1441552435@nixpkgs.nixlore.dev>
In-Reply-To: <278532.patch.cfa382c192be@nixpkgs.nixlore.dev>
References: <278532@nixpkgs.nixlore.dev> <278532.patch.cfa382c192be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278532#discussion_r1441552435
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/dayon/default.nix b/pkgs/applications/networking/remote/dayon/default.nix
> @@ -32,15 +32,15 @@ stdenv.mkDerivation rec {
> [...]
>    installPhase = ''
>      runHook preInstall
> +
> +    install -Dm644 resources/dayon.png $out/share/icons/hicolor/128x128/apps/dayon.png
> +    install -Dm644 resources/deb/*.desktop -t $out/share/applications
> +    substituteInPlace $out/share/applications/*.desktop \
> +      --replace "/usr/bin/dayon/dayon.png" "dayon"
> +

On second thought, can we leave copyDesktopItems and patch the desktop files in pre/postFixup? You're copying them as is and modifying them later anyway
