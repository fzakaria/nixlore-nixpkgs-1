From: "Keyhoh" <Keyhoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NOTONOTO pkgs does not add fonts
Date: Mon, 25 Nov 2024 23:13:47 +0000
Message-ID: <359013.c2499224414@nixpkgs.nixlore.dev>
In-Reply-To: <359013@nixpkgs.nixlore.dev>
References: <359013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359013#issuecomment-2499224414
X-GitHub-Login: Keyhoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the fonts installed.

NOTONOTO is a font that combines Noto Sans Mono and Noto Sans JP.
Those fonts are for building NOTONOTO.

I think the code would look like this:

```nix
  pname = "notonoto";
  version = "0.0.3";

  src = fetchzip {
    url = "https://github.com/yuru7/NOTONOTO/releases/download/v${version}/NOTONOTO_v${version}.zip";
    hash = "sha256-s2B9QAjAkhzIaaB2oFGNJmzdhS7DdY9ZeQGAvWSClFA=";
  };

  installPhase = ''
    runHook preInstall

    install -Dm444 NOTONOTO/*.ttf -t $out/share/fonts/truetype/notonoto
    install -Dm444 NOTONOTO35/*.ttf -t $out/share/fonts/truetype/notonoto-35
    install -Dm444 NOTONOTOConsole/*.ttf -t $out/share/fonts/truetype/notonoto-console
    install -Dm444 NOTONOTO35Console/*.ttf -t $out/share/fonts/truetype/notonoto-35console

    runHook postInstall
  '';
```

```nix
  pname = "notonoto-hs";
  version = "0.0.3";

  src = fetchzip {
    url = "https://github.com/yuru7/NOTONOTO/releases/download/v${version}/NOTONOTO_HS_v${version}.zip";
    hash = "sha256-+vW2UUqWnhlRe5/da0M3OiA0j23xcKbnmwZ6OX4NDAQ=";
  };

  installPhase = ''
    runHook preInstall

    install -Dm444 NOTONOTO_HS/*.ttf -t $out/share/fonts/truetype/notonoto-hs
    install -Dm444 NOTONOTO35_HS/*.ttf -t $out/share/fonts/truetype/notonoto-hs-35
    install -Dm444 NOTONOTOConsole_HS/*.ttf -t $out/share/fonts/truetype/notonoto-hs-console
    install -Dm444 NOTONOTO35Console_HS/*.ttf -t $out/share/fonts/truetype/notonoto-hs-35console

    runHook postInstall
  '';
```
