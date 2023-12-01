From: "alex-fu27" <alex-fu27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: libadwaita-without-adwaita
Date: Fri, 01 Dec 2023 09:13:21 +0000
Message-ID: <270458.c1835737967@nixpkgs.nixlore.dev>
In-Reply-To: <270458@nixpkgs.nixlore.dev>
References: <270458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270458#issuecomment-1835737967
X-GitHub-Login: alex-fu27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this is a patch for the original libadwaita.
The thing is that in Nix, if you apply a patch to a library, all applications depending on that library need to be rebuilt. So I do not want to try this out myself, but to apply this patch to your system, try adding an [Overlay](https://nixos.wiki/wiki/Overlays) to your NixOS configuration like this:
```nix
nixpkgs.overlays = let
      aurRepo = pkgs.fetchgit {
            url = "https://aur.archlinux.org/libadwaita-without-adwaita-git.git";
            rev = "f3fd1a3412eed5c901145932f7d8d37ad8f8ca36";
            hash = ""; # fix later
      };
      themingPatch = aurRepo + "/theming_patch.diff";
in [
    (final: prev: {
	libadwaita = prev.libadwaita.overrideAttrs (old: {
            patches = (old.patches or []) ++ [
                themingPatch
            ];
	});
    })];
```

Now I dont know if it is desirable to have this in nixpkgs. I am also "new" to the Nix ecosystem, so I dont know whom to ask. If you want, find the maintainers of the `libadwaita` package in nixpkgs and ask them to add an override switch for the `libadwaita` package to enable the patch.
