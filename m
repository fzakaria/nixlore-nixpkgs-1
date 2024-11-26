From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghostscript-10.04.0
Date: Tue, 26 Nov 2024 14:37:04 +0000
Message-ID: <355377.c2500972188@nixpkgs.nixlore.dev>
In-Reply-To: <355377@nixpkgs.nixlore.dev>
References: <355377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355377#issuecomment-2500972188
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as @HPRIOR said, adding the overlay fixed it for me. I also had to apply another one to fix `p11-kit`, which was also [failing](https://github.com/NixOS/nixpkgs/issues/247024#issuecomment-2480872096):

```nix
# darwin.nix

nixpkgs.overlays = [
    (final: prev: {
      ghostscript = ghostscript-fix.legacyPackages.${prev.system}.ghostscript;

      p11-kit = prev.p11-kit.overrideAttrs (oldAttrs: {
        mesonCheckFlags = oldAttrs.mesonCheckFlags or [ ] ++ [
          "--timeout-multiplier"
          "0"
        ];
      });
    })
  ];
```
