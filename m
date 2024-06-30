From: "anpandey" <anpandey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KOReader segmentation fault
Date: Sun, 30 Jun 2024 17:19:22 +0000
Message-ID: <316621.c2198626476@nixpkgs.nixlore.dev>
In-Reply-To: <316621@nixpkgs.nixlore.dev>
References: <316621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316621#issuecomment-2198626476
X-GitHub-Login: anpandey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using this overlay to downgrade back to `2023.04` worked for me to fix the segfault. Note that you might have to delete `~/.config/koreader/cache/fontlist/`:

```nix
(self: super: {
      koreader = super.koreader.overrideAttrs (old: let
        luajit_lua52 = super.luajit.override { enable52Compat = true; };
        src_repo = super.fetchFromGitHub {
          repo = "koreader";
          owner = "koreader";
          rev = "v2023.04";
          fetchSubmodules = true;
          hash = "sha256-c3j6hs0W0H2jDg6JVfU6ov7r7kucbqrQqf9PAvYBcJ0=";
        };
        src = super.fetchurl {
          url = "https://github.com/koreader/koreader/releases/download/v2023.04/koreader-2023.04-amd64.deb";
          hash = "sha256-tRUeRB1+UcWT49dchN0YDvd0L5n1YRdtMSFc8yy6m5o=";
        };
        in {
        version = "2023.04";
        unpackCmd = "dpkg-deb -x ${src} .";
        installPhase = ''
          mkdir -p $out
          cp -R usr/* $out/
          ln -sf ${luajit_lua52}/bin/luajit $out/lib/koreader/luajit
          ln -sf ${super.sdcv}/bin/sdcv $out/lib/koreader/sdcv
          ln -sf ${super.gnutar}/bin/tar $out/lib/koreader/tar
          find ${src_repo}/resources/fonts -type d -execdir cp -r '{}' $out/lib/koreader/fonts \;
          find $out -xtype l -print -delete
          wrapProgram $out/bin/koreader --prefix LD_LIBRARY_PATH : ${
            lib.makeLibraryPath [ super.gtk3-x11 super.SDL2 super.glib ]
          }
         '';
      });
    })
```
