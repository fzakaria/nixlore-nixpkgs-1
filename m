From: "Libadoxon" <Libadoxon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NSIS: Add `zlib-amd64-unicode` stub
Date: Mon, 09 Dec 2024 17:06:25 +0000
Message-ID: <363555.c2528769042@nixpkgs.nixlore.dev>
In-Reply-To: <363555@nixpkgs.nixlore.dev>
References: <363555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363555#issuecomment-2528769042
X-GitHub-Login: Libadoxon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well that's sad to hear. I fixed it using this overlay:
```nix
(final: prev: {
    nsis = prev.nsis.overrideAttrs (old: rec {
      version = "3.09";
      src = prev.fetchurl {
        url = "mirror://sourceforge/project/nsis/NSIS%203/${version}/nsis-${version}-src.tar.bz2";
        sha256 = "sha256-DNhGxunFkGgCCoe/ylVtTGMPLF1VTBCYAkQlJC3cVuI=";
      };
      srcWinDistributable = prev.stdenv.mkDerivation {
        pname = "nsis-common";
        inherit version;

        src = prev.fetchurl {
          url = "http://archive.ubuntu.com/ubuntu/pool/universe/n/nsis/nsis-common_${version}-4ubuntu1_all.deb";
          hash = "sha256-SUcbneve5HUeu0yva3BcxMZ47r+uzvvlY2IliJP4WFk=";
        };

        nativeBuildInputs = with prev; [
          unp
          zstd
        ];

        unpackPhase = ''
          mkdir -p $out/tmp
          cd $out/tmp
          unp $src
          tar --zstd -xvf ./data.tar.zst
          mv usr/share/nsis/* $out
          cd $out
          rm -r $out/tmp
        '';
        dontConfigure = true;
        dontBuild = true;
        dontInstall = true;
        dontFixup = true;
      };

      postUnpack = ''
        mkdir -p $out/share/nsis
        cp -avr ${srcWinDistributable}/{Contrib,Include,Plugins,Stubs} \
          $out/share/nsis
        chmod -R u+w $out/share/nsis
      '';
    });
  })
```
It's a very hacky solution though.
