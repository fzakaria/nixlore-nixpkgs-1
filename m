From: "traleig1" <traleig1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gi-graphene: fix dependency on graphene
Date: Fri, 10 Nov 2023 17:35:28 +0000
Message-ID: <262103.c1806147874@nixpkgs.nixlore.dev>
In-Reply-To: <262103@nixpkgs.nixlore.dev>
References: <262103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262103#issuecomment-1806147874
X-GitHub-Login: traleig1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm out of my league here, but on the off-chance this is of any help - I ran into both "missing dependencies" and "arguments too long" while trying to build a `gi-gtk-4` app on `nixos-unstable`. Poking around in the dark, I managed to get through the build and run the app using `gi-graphene-1.0.5` with some overrides and strictDeps, as mentioned in https://github.com/NixOS/nixpkgs/issues/41340:

```nix
overlay = final: prev: let
  gtkDeps = [
    final.graphene final.gdk-pixbuf final.gtk4
    final.pcre final.pcre2
    final.util-linux.dev final.libselinux final.libsepol
    final.fribidi final.libthai final.libdatrie final.xorg.libXdmcp
  ];
in {
  haskell = prev.haskell // {
    packageOverrides = hfinal: hprev:
      prev.haskell.packageOverrides hfinal hprev // {
        gi-graphene = (hfinal.callHackage "gi-graphene" "1.0.5" {
          graphene-gobject = final.graphene;
        }).overrideAttrs (oldAttrs: { strictDeps = true; });
        gi-gsk = (hfinal.callHackage "gi-gsk" "4.0.7" { }).overrideAttrs (oldAttrs: { strictDeps = true; buildInputs = gtkDeps; });
        gi-gdk = (hfinal.callHackage "gi-gdk" "4.0.7" { }).overrideAttrs (oldAttrs: { strictDeps = true; buildInputs = gtkDeps; });
        gi-gtk = (hfinal.callHackage "gi-gtk" "4.0.8" { }).overrideAttrs (oldAttrs: { strictDeps = true; buildInputs = gtkDeps; });
        "${name}" = hfinal.callCabal2nix name ./. { };
      };
  };
  "${name}" = final.haskell.lib.compose.justStaticExecutables final.haskellPackages.${name};
};
```

Haven't done much but draw some pixels to the screen, so no idea if it'll break somewhere else at runtime, but so far it hasn't complained.
