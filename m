From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vintagestory: init at 1.20.11
Date: Sun, 08 Jun 2025 16:04:02 +0000
Message-ID: <414845.c2954153627@nixpkgs.nixlore.dev>
In-Reply-To: <414845@nixpkgs.nixlore.dev>
References: <414845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414845#issuecomment-2954153627
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be in a working and usable state right now. Also has initial mod support, through my 3rd party flake [vs2nix](https://github.com/dtomvan/vs2nix):
```nix
let
  modPath = (builtins.toString (inputs.vs2nix.legacyPackages.x86_64-linux.makeModsDir "my-mods" (mods: with mods; [
    primitivesurvival
    carryon
    xskills
  ])));
  # but also entirely possible
  primitiveSurvival = pkgs.fetchurl {
    url = "https://moddbcdn.vintagestory.at/primitivesurvival_3._37f0da5e27d730e2bfeadc852b08588f.zip?dl=primitivesurvival_3.7.7.zip";
    hash = "sha256-+ervSb/u43e1pIb/YmI9+f5bpLK1KfdF5+5sERJ/xnw=";
  };
  modPath = (builtins.toString (pkgs.linkFarm "my-mods" [ 
    { name = "primitivesurvival.zip"; path = ./path/to/primitive-survival.zip; }
    # etc
  ]));
  # or manually place mods into /var/lib/vintagestory
in
  services.vintagestory = {
    enable = true;
    host = "127.0.0.1";
    port = 42420;
    extraFlags = [
      "--addModPath"
      modPath
    ];
  };
```

Would be nice to get this merged, so I don't have to use nixpkgs master to build my config like this.
