From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bombsquad: init at 1.7.34
Date: Tue, 07 May 2024 19:22:20 +0000
Message-ID: <309886.rc1592957273@nixpkgs.nixlore.dev>
In-Reply-To: <309886.patch.022ab91f56c9@nixpkgs.nixlore.dev>
References: <309886@nixpkgs.nixlore.dev> <309886.patch.022ab91f56c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309886#discussion_r1592957273
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bombsquad/package.nix b/pkgs/by-name/bo/bombsquad/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +      homepage = "https://ballistica.net";
> +      changelog = "https://ballistica.net/downloads?display=changelog";
> +      license = with licenses; [mit unfree];
> +      maintainers = with maintainers; [syedahkam];
> +      platforms = lib.platforms.linux;
> +      mainProgram = "bombsquad";
> +    };
> +  }

```suggestion
  stdenv.mkDerivation (finalAttrs: {
    name = "bombsquad";
    version = "1.7.34";
    sourceRoot = ".";
    src = fetchurl {
      url = "https://files.ballistica.net/bombsquad/builds/${archive.name}_${finalAttrs.version}.tar.gz";
      sha1 = archive.sha1;
    };

    bombsquadIcon = fetchurl {
      url = "https://files.ballistica.net/bombsquad/promo/BombSquadIcon.png";
      hash = "sha256-MfOvjVmjhLejrJmdLo/goAM9DTGubnYGhlN6uF2GugA=";
    };

    nativeBuildInputs = [python312 SDL2 libvorbis openal libgcc makeWrapper autoPatchelfHook];

    desktopItem = makeDesktopItem {
      name = "bombsquad";
      genericName = "bombsquad";
      desktopName = "BombSquad";
      icon = "bombsquad";
      exec = "bombsquad";
      comment = "An explosive arcade-style party game.";
      categories = ["Game"];
    };

    installPhase = ''
      runHook preInstall

      base=${archive.name}_${finalAttrs.version}

      install -m755 -D $base/bombsquad $out/bin/bombsquad
      install -dm755 $base/ba_data $out/usr/share/bombsquad/ba_data
      cp -r $base/ba_data $out/usr/share/bombsquad/

      wrapProgram "$out/bin/bombsquad" \
        --add-flags ${lib.escapeShellArg commandLineArgs} \
        --add-flags "-d $out/usr/share/bombsquad"

      cp -r ${finalAttrs.desktopItem}/share/applications $out/usr/share
      install -Dm755 ${finalAttrs.bombsquadIcon} $out/usr/share/icons/hicolor/32x32/apps/bombsquad.png

      runHook postInstall
    '';

    meta = with lib; {
      description = "BombSquad is a free, multiplayer, arcade-style game for up to eight players that combines elements of fighting games and first-person shooters (FPS)";
      homepage = "https://ballistica.net";
      changelog = "https://ballistica.net/downloads?display=changelog";
      license = with licenses; [mit unfree];
      maintainers = with maintainers; [syedahkam];
      platforms = lib.platforms.linux;
      mainProgram = "bombsquad";
    };
  })
```

Using `rec` is considered a bad practice. Please use the `finalAttrs` pattern. You can learn more about it here: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
