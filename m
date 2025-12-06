From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: mutant-emoji
Date: Sat, 06 Dec 2025 16:54:36 +0000
Message-ID: <312823.c3620693508@nixpkgs.nixlore.dev>
In-Reply-To: <312823@nixpkgs.nixlore.dev>
References: <312823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312823#issuecomment-3620693508
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone interested i managed to make a basic package for nix based on the emoji fonts built in https://github.com/Zentropivity/mutant_standard_ttf
```nix
{
  lib,
  stdenvNoCC,
  fetchurl,
}:

stdenvNoCC.mkDerivation rec {
  pname = "mutant-standard-emoji";
  version = "2024.06-3";

  src = fetchurl {
    url = "https://github.com/Zentropivity/mutant_standard_ttf/releases/download/${version}/MutantStandardEmoji-CBDT.ttf";
    hash = "sha256-l3jRTC3SFZ4qOYke/RdK3I7ue2KgOT+886uVHUGG2Yk=";
  };

  dontUnpack = true;
  dontConfigure = true;
  dontBuild = true;

  installPhase = ''
    runHook preInstall

    install -Dm644 $src $out/share/fonts/truetype/MutantStandardEmoji-CBDT.ttf

    runHook postInstall
  '';

  meta = with lib; {
    description = "Mutant Standard emoji set as a TTF font";
    homepage = "https://mutant.tech/";
    license = licenses.cc-by-nc-sa-40;
    platforms = platforms.all;
  };
}
```
Demo in ghostty:
https://github.com/user-attachments/assets/26e641c7-e96d-4e4d-b934-10b392083237
