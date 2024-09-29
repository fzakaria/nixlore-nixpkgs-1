From: "caspervk" <caspervk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild` and `nix build` use different TMPDIR for builddirs
Date: Sun, 29 Sep 2024 19:54:10 +0000
Message-ID: <293114.c2381582141@nixpkgs.nixlore.dev>
In-Reply-To: <293114@nixpkgs.nixlore.dev>
References: <293114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293114#issuecomment-2381582141
X-GitHub-Login: caspervk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this can be worked around by wrapping `nixos-rebuild` to set `TMPDIR`. I could only get it working using this "discouraged and impractical" method from [the wiki](https://wiki.nixos.org/wiki/Nix_Cookbook#Wrapping_packages):
```nix
{...}: {
  nixpkgs.overlays = [
    (final: prev: {
      nixos-rebuild = prev.nixos-rebuild.overrideAttrs (oldAttrs: {
        nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [prev.makeWrapper];
        postInstall =
          oldAttrs.postInstall
          + ''
            wrapProgram $out/bin/nixos-rebuild \
              --set TMPDIR /var/tmp
          '';
      });
    })
  ];
}
```

Ideally, I would like a simpler overlay, such as
```nix
{...}: {
  nixpkgs.overlays = [
    (final: prev: {
      nixos-rebuild = prev.symlinkJoin {
        name = "nixos-rebuild";
        paths = [prev.nixos-rebuild];
        buildInputs = [prev.makeWrapper];
        postBuild = ''
          wrapProgram $out/bin/nixos-rebuild \
            --set TMPDIR /var/tmp
        '';
      };
    })
  ];
}
```
but it causes a `attribute 'override' missing` error.
