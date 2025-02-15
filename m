From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openomf: init at 0.8.1
Date: Sat, 15 Feb 2025 23:52:16 +0000
Message-ID: <382398.c2661151672@nixpkgs.nixlore.dev>
In-Reply-To: <382398@nixpkgs.nixlore.dev>
References: <382398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382398#issuecomment-2661151672
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Builds but does not run on aarch64-darwin: `Missing file /Users/ece/.cache/nixpkgs-review/pr-382398-1/results/openomf-aarch64-darwin/bin/INTRO.BK`

I'm not very familiar with Darwin, can you try building with this and see if it resolves the issue?

``` nix
{
  lib,
  stdenv,
  fetchFromGitHub,
  fetchurl,
  cmake,
  argtable,
  enet,
  libconfuse,
  libepoxy,
  libpng,
  libxmp,
  SDL2,
  SDL2_mixer,
  unzip,
  zlib,
}:

let
  assets = fetchurl {
    url = "https://www.omf2097.com/pub/files/omf/omf2097-assets.zip";
    hash = "sha256-3kcseGrfnmGL9LcaXyy4W7CwkPJ9orMAjzBUU6jepn0=";
  };
  icons = fetchurl {
    url = "https://www.omf2097.com/pub/files/omf/openomf-icons.zip";
    hash = "sha256-8LWmrkY3ZiXcuVe0Zj90RQFUTwM27dJ4ev9TiBGoVk0=";
  };
in
stdenv.mkDerivation (finalAttrs: {
  pname = "openomf";
  version = "0.7.1";

  src = fetchFromGitHub {
    owner = "omf2097";
    repo = "openomf";
    tag = finalAttrs.version;
    hash = "sha256-AMX905DEU+IeNIzMhyLYnaO9ESpzJo0nFrogSB4TxrQ=";
  };

  nativeBuildInputs = [
    cmake
    unzip
  ];

  buildInputs = [
    argtable
    enet
    libconfuse
    libepoxy
    libpng
    libxmp
    SDL2
    SDL2_mixer
    zlib
  ];

  postInstall =
    let
      outputDir = if stdenv.hostPlatform.isLinux then "share/games/openomf" else "bin";
    in
    ''
      mkdir -p $out/share/icons/hicolor/256x256/apps
      unzip -j ${assets} -d $out/${outputDir}
      unzip -p ${icons} omf-logo/omf-256x256.png > $out/share/icons/hicolor/256x256/apps/org.openomf.OpenOMF.png
      install -Dm644 $src/resources/flatpak/org.openomf.OpenOMF.desktop $out/share/applications/org.openomf.OpenOMF.desktop
    '';

  meta = {
    description = "One Must Fall 2097 Remake";
    homepage = "https://www.openomf.org";
    changelog = "https://github.com/omf2097/openomf/releases/tag/${finalAttrs.version}/CHANGELOG.md";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ keenanweaver ];
    mainProgram = "openomf";
    platforms = lib.platforms.all;
  };
})
```
