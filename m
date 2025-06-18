From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nero-umu: init at 1.1.1
Date: Wed, 18 Jun 2025 09:16:39 +0000
Message-ID: <417756.rc2154100356@nixpkgs.nixlore.dev>
In-Reply-To: <417756.patch.07bf7cc418af@nixpkgs.nixlore.dev>
References: <417756@nixpkgs.nixlore.dev> <417756.patch.07bf7cc418af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417756#discussion_r2154100356
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nero-umu/package.nix b/pkgs/by-name/ne/nero-umu/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +  installPhase = ''
> +    install -Dm755 "nero-umu" "$out/bin/nero-umu"
> +    install -Dm755 "${src}/img/ico/ico_32.png" "$out/share/icons/hicolor/32x32/apps/xyz.TOS.Nero.png"
> +    install -Dm755 "${src}/img/ico/ico_48.png" "$out/share/icons/hicolor/48x48/apps/xyz.TOS.Nero.png"
> +    install -Dm755 "${src}/img/ico/ico_64.png" "$out/share/icons/hicolor/64x64/apps/xyz.TOS.Nero.png"
> +    install -Dm755 "${src}/img/ico/ico_128.png" "$out/share/icons/hicolor/128x128/apps/xyz.TOS.Nero.png"
> +    install -Dm755 "${src}/xyz.TOS.Nero.desktop" "$out/share/applications/xyz.TOS.Nero.desktop"
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -Dm755 "nero-umu" "$out/bin/nero-umu"
    for size in 32 48 64 128; do
      install -Dm644 "${src}/img/ico/ico_"$size".png" "$out/share/icons/hicolor/"$size"x"$size"/apps/xyz.TOS.Nero.png"
    done
    install -Dm644 "${src}/xyz.TOS.Nero.desktop" "$out/share/applications/xyz.TOS.Nero.desktop"
    runHook postInstall
  '';
```
