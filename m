From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] vinegar: add segrevert patch for wine
Date: Wed, 13 Dec 2023 17:42:05 +0000
Message-ID: <273810.c1854434746@nixpkgs.nixlore.dev>
In-Reply-To: <273810@nixpkgs.nixlore.dev>
References: <273810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273810#issuecomment-1854434746
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, I'll adjust my code to only include the 64-bit version of Wine so that the package doesn't take as long to build.
> 
> I will also do some testing before reporting back in a bit.

```nix
{ lib
, buildGoModule
, fetchFromGitHub
, wine64Packages
, makeBinaryWrapper
, pkg-config
, libGL
, libxkbcommon
, fetchpatch
, xorg
}:
let
  # wine-staging doesn't support overrideAttrs for now
  wine = wine64Packages.stagingFull.overrideDerivation (oldAttrs: {
    patches =
      (oldAttrs.patches or [ ])
      ++ [
        # upstream issue: https://bugs.winehq.org/show_bug.cgi?id=55604
        (fetchpatch {
          name = "segregrevert.patch";
          url = "https://raw.githubusercontent.com/flathub/io.github.vinegarhq.Vinegar/4f2d744c80477e54426299aa171c1f0ea8282d27/patches/wine/segregrevert.patch";
          revert = false;
          hash = "sha256-GTOBKnvk3JUuoykvQlOYDLt/ohCeqJfugnQnn7ay5+w=";
        })
      ];
  });
in
buildGoModule rec {
  pname = "vinegar";
  version = "1.5.9";

  src = fetchFromGitHub {
    owner = "vinegarhq";
    repo = "vinegar";
    rev = "v${version}";
    hash = "sha256-cLzQnNmQYyAIdTGygk/CNU/mxGgcgoFTg5G/0DNwpz4=";
  };

  vendorHash = "sha256-DZI4APnrldnwOmLZ9ucFBGQDxzPXTIi44eLu74WrSBI=";

  nativeBuildInputs = [ pkg-config makeBinaryWrapper ];
  buildInputs = [ libGL libxkbcommon xorg.libX11 xorg.libXcursor xorg.libXfixes wine ];

  buildPhase = ''
    runHook preBuild
    make PREFIX=$out
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall
    make PREFIX=$out install
    runHook postInstall
  '';

  postInstall = ''
    wrapProgram $out/bin/vinegar \
      --prefix PATH : ${lib.makeBinPath [ wine ]}
  '';

  meta = with lib; {
    description = "An open-source, minimal, configurable, fast bootstrapper for running Roblox on Linux";
    homepage = "https://github.com/vinegarhq/vinegar";
    changelog = "https://github.com/vinegarhq/vinegar/releases/tag/v${version}";
    mainProgram = "vinegar";
    license = licenses.gpl3Only;
    platforms = [ "x86_64-linux" "i686-linux" ];
    maintainers = with maintainers; [ nyanbinary ];
  };
}
```
Here what I got (modified from your derivation), there is no need for pkgs, I'm pretty sure you can call wine directly.
