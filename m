From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: edk2: overrideAttrs not working
Date: Fri, 13 Jun 2025 13:08:33 +0000
Message-ID: <416414.c2970339132@nixpkgs.nixlore.dev>
In-Reply-To: <416414@nixpkgs.nixlore.dev>
References: <416414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416414#issuecomment-2970339132
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The second issue is due to the way we reference `edk2` from `buildPackages` in `mkDerivation` for cross-compilation.  Could you check if the following works for you with your commit from #416413:
```nix
let
  some-edk2 =
    (edk2.overrideAttrs (finalAttrs: rec {
      version = "202411";
      srcWithVendoring = fetchFromGitHub {
        owner = "tianocore";
        repo = "edk2";
        tag = "edk2-stable${version}";
        fetchSubmodules = true;
        hash = "sha256-KYaTGJ3DHtWbPEbP+n8MTk/WwzLv5Vugty/tvzuEUf0=";
      };
    })).override
      { buildPackages = buildPackages.extend (final: prev: { edk2 = some-edk2; }); };
in
OVMF.override { edk2 = some-edk2; }
```
