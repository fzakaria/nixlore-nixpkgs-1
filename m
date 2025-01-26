From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Torzu: udev rules have no effect on Joycons
Date: Sun, 26 Jan 2025 09:09:32 +0000
Message-ID: <374238.c2614286879@nixpkgs.nixlore.dev>
In-Reply-To: <374238@nixpkgs.nixlore.dev>
References: <374238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374238#issuecomment-2614286879
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here it is as an overlay (I typo'd the `-i` in the previous comment; edited it after)...  It works! Yay!
```nix  
nixpkgs.overlays = [
    (final: prev: {
      torzu = prev.torzu.overrideAttrs (_: {
          postInstall = "
            install -Dm444 $src/dist/72-yuzu-input.rules $out/lib/udev/rules.d/72-yuzu-input.rules
            sed -i 's/057e:/057E:/' $out/lib/udev/rules.d/72-yuzu-input.rules
          ";
      });
    })
];
```
