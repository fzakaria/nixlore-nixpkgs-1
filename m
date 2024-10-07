From: "wdcocq" <wdcocq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Klipper flash script is broken
Date: Mon, 07 Oct 2024 13:47:12 +0000
Message-ID: <279552.c2396986023@nixpkgs.nixlore.dev>
In-Reply-To: <279552@nixpkgs.nixlore.dev>
References: <279552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279552#issuecomment-2396986023
X-GitHub-Login: wdcocq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be broken by the following change: https://github.com/NixOS/nixpkgs/commit/48384b974484ef14ee65c202423810b871cacd42 

The `klipper-flash` package (which is used to create the flash scripts) calls `make flash` on the klipper source instead of using the flashing utilities directly (stm32flash, etc). And the missing files trigger a rebuild. This obviously fails because it's read-only.

Reverting the change with an overlay makes it work again:
```nix
(final: prev: 
  klipper-firmware = prev.klipper-firmware.overrideAttrs (old: {
    installPhase = ''
      mkdir -p $out
      cp ./.config $out/config
      cp -r out/* $out
    '';
  });
)
```

That said, I'm not exactly sure whether we should fix klipper-firmware or klipper-flash in this case.

Anyway the earlier solutions of overlay-fs, etc. don't make a lot of sense as the klipper firmware is build upon nixos rebuild.
