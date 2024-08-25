From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siyuan: add desktop entry & icon, enable wayland ime
Date: Sun, 25 Aug 2024 00:02:16 +0000
Message-ID: <337021.rc1730175191@nixpkgs.nixlore.dev>
In-Reply-To: <337021.patch.7941f311e0bc@nixpkgs.nixlore.dev>
References: <337021@nixpkgs.nixlore.dev> <337021.patch.7941f311e0bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337021#discussion_r1730175191
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/siyuan/package.nix b/pkgs/by-name/si/siyuan/package.nix
> @@ -117,12 +132,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  };
> +
> +  postInstall = ''
> +    for i in 16 24 48 64 96 128 256 512; do
> +      mkdir -p $out/share/icons/hicolor/''${i}x''${i}/apps
> +      convert -background none -resize ''${i}x''${i} ${icon} $out/share/icons/hicolor/''${i}x''${i}/apps/${pname}.png
> +    done
> +  '';

```suggestion
  postInstall = ''
    install -Dm644 src/assets/icon.svg $out/share/icons/hicolor/scalable/apps/siyuan.svg
  '';
```

This is probably much easier, no need to generate pngs.

Also, no need to fetch the icon separately, since the github repo's contents are already in the build directory.

This should probably just be merged into `installPhase` instead of using `postInstall`.

Please also remove the unused stuff left over after this change.
