From: "ASHGOLDOFFICIAL" <ASHGOLDOFFICIAL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gb-studio: init at 3.1.0
Date: Sun, 16 Jun 2024 04:50:27 +0000
Message-ID: <268959.c2171045135@nixpkgs.nixlore.dev>
In-Reply-To: <268959@nixpkgs.nixlore.dev>
References: <268959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268959#issuecomment-2171045135
X-GitHub-Login: ASHGOLDOFFICIAL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how to install desktop file and icons. To do so, I need to override some phase but every phase is needed and is hard to recreate (I wish I could use something like `prevAttrs` but it seems that I cannot pass a function to `mkYarnPackage`). Anyway, it builds (sometimes). But I don't know how to `npm start` after that. So I'll leave my attempt for someone else.

My progress:
```nix
{ lib
, mkYarnPackage
, fetchFromGitHub
, makeDesktopItem
, imagemagick
, nodejs
, yarn
}:

mkYarnPackage rec {
  pname = "gb-studio";
  version = "3.2.1";

  src = fetchFromGitHub {
    owner = "chrismaltby";
    repo = "gb-studio";
    rev = "refs/tags/v${version}";
    hash = "sha256-hF8aDTg7v9p0d9AUE2NNhQACgggMEbi5afzK1GqUHx0=";
  };

  strictDeps = true;

  # doDist = false;

  nativeBuildInputs = [
    imagemagick
    nodejs
    yarn
  ];

  # installPhase = let
  #   desktopItem = makeDesktopItem {
  #     name = pname;
  #     desktopName = "GB Studio";
  #     comment = "Visual retro game maker";
  #     genericName = "GB Studio";
  #     exec = "${meta.mainProgram} %U";
  #     icon = pname;
  #     type = "Application";
  #     startupNotify = true;
  #     categories = [ "Development" "Building" "IDE" ];
  #   };
  # in ''
  #   runHook preInstall
  #
  #   pushd ./deps/gb-studio
  #   for size in 64 128 256 512 1024; do
  #     mkdir -p $out/share/icons/hicolor/"$size"x"$size"/
  #     convert -resize "$size"x"$size" ./src/assets/app/icon/app_icon.png \
  #        $out/share/icons/hicolor/"$size"x"$size"/${pname}.png
  #   done
  #   popd
  #
  #   install -Dm 644 ${desktopItem}/share/applications/*.desktop \
  #     -t $out/share/applications
  #
  #   runHook postInstall
  # '';

  meta = {
    description = "A quick and easy to use drag and drop retro game creator for your favourite handheld video game system";
    homepage = "https://www.gbstudio.dev/";
    downloadPage = "https://chrismaltby.itch.io/gb-studio";
    changelog = "https://github.com/chrismaltby/gb-studio/releases/tag/v${version}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ ashgoldofficial musjj ];
    mainProgram = pname;
    platforms = lib.platforms.linux;
  };
}

```
