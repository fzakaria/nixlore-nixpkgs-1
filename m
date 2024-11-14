From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] panda3ds: init at 0.8.0-unstable-2024-11-12
Date: Thu, 14 Nov 2024 15:15:39 +0000
Message-ID: <355669.rc1842400777@nixpkgs.nixlore.dev>
In-Reply-To: <355669.patch.31eae88e3634@nixpkgs.nixlore.dev>
References: <355669@nixpkgs.nixlore.dev> <355669.patch.31eae88e3634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355669#discussion_r1842400777
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/panda3ds/package.nix b/pkgs/by-name/pa/panda3ds/package.nix
> @@ -0,0 +1,199 @@
> [...]
> +    install -Dm755 /build/source/build/Alber $out/bin/Alber
> +
> +    # desktop file
> +    install -Dm444 $src/.github/Alber.desktop $out/share/applications/Alber.desktop
> +
> +    # icons
> +    mkdir -p $out/share/icons/hicolor/256x256/apps
> +    for size in 16 32 48 64 72 96 128 192 256 512 1024; do

O_O Do we really need this many sizes for the icons? Usually just having 256x256 works fine, maybe 512x512
