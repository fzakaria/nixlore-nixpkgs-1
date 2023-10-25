From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fcitx5-nord: init at unstable-2021-07-27, fcitx5-material-color: init at 0.2.1
Date: Wed, 25 Oct 2023 17:35:57 +0000
Message-ID: <263319.rc1372106425@nixpkgs.nixlore.dev>
In-Reply-To: <263319.patch.8a9d735e425f@nixpkgs.nixlore.dev>
References: <263319@nixpkgs.nixlore.dev> <263319.patch.8a9d735e425f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263319#discussion_r1372106425
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-material-color/package.nix b/pkgs/by-name/fc/fcitx5-material-color/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +      _variant_name=Material-Color-$_variant
> +      install -dm755 $_variant_name $out/share/fcitx5/themes/$_variant_name
> +      ln -sv ../../../$pname/arrow.png $out/share/fcitx5/themes/$_variant_name/
> +      ln -sv ../../../$pname/radio.png $out/share/fcitx5/themes/$_variant_name/
> +      install -Dm644 theme-$_variant.conf $out/share/fcitx5/themes/$_variant_name/theme.conf
> +      sed -i "s/^Name=.*/Name=$_variant_name/" $out/share/fcitx5/themes/$_variant_name/theme.conf
> +    done
> +  '';

[Don't forget the `runHook`s :) (see checklist)](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#new-packages)

Also, I'm not entirely sure about all of this moving stuff around into each separate directory. Is it just to make it neat and clean, or is it a functional requirement?

```suggestion
  installPhase = ''
    runHook preInstall
    
    install -Dm644 arrow.png radio.png -t $out/share/${finalAttrs.pname}/
    for _variant in black blue brown deepPurple indigo orange pink red sakuraPink teal; do
      _variant_name=Material-Color-$_variant
      install -dm755 $_variant_name $out/share/fcitx5/themes/$_variant_name
      ln -sv ../../../$pname/arrow.png $out/share/fcitx5/themes/$_variant_name/
      ln -sv ../../../$pname/radio.png $out/share/fcitx5/themes/$_variant_name/
      install -Dm644 theme-$_variant.conf $out/share/fcitx5/themes/$_variant_name/theme.conf
      sed -i "s/^Name=.*/Name=$_variant_name/" $out/share/fcitx5/themes/$_variant_name/theme.conf
    done
    
    runHook postInstall
  '';
```
