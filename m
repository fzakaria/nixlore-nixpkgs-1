From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astromenace: 1.4.2 -> 1.4.3
Date: Fri, 07 Nov 2025 23:27:06 +0000
Message-ID: <383577.c3505361405@nixpkgs.nixlore.dev>
In-Reply-To: <383577@nixpkgs.nixlore.dev>
References: <383577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383577#issuecomment-3505361405
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that works! – This is [the overlay](https://gitlab.com/painless-software/nixos-config/-/commit/55fff939b3f64a4d25f8c867862aa94f0cf4cea1) that I use to install also the desktop file along with the related icons:

```nix
_: prev: {
  astromenace = prev.astromenace.overrideAttrs (old: with prev; rec {
    desktopItems = [
      "${old.src}/share/astromenace.desktop"
    ];
    installPhase = ''
      ${old.installPhase}

      for res in 64 128; do
        install -Dm644 ${old.src}/share/astromenace_"$res".png \
          $out/share/icons/hicolor/"$res"x"$res"/apps/astromenace.png
      done
    '';
    nativeBuildInputs = old.nativeBuildInputs ++ [
      copyDesktopItems
    ];
  });
}
```
