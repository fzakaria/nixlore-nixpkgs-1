From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsForCross: add a way to create custom cross system package set
Date: Mon, 29 Apr 2024 15:21:53 +0000
Message-ID: <306625.c2083025860@nixpkgs.nixlore.dev>
In-Reply-To: <306625@nixpkgs.nixlore.dev>
References: <306625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306625#issuecomment-2083025860
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> -1 on adding a function for this when `import pkgs.path { inherit (pkgs) config overlays; }` works fine.

Don't forget that there are also `crossOverlays` and `stdenvStages` that, as far as I see, are not as easilly available. I agree that in the end, it is the same, but this ensures that you really use the same setting except those inherited even in the future if some argument gets added or removed. There might also be an option to include all initialization arguments to some attribute set and could be just used to reinitialize the same package set (such as `import pkgs.path (pkgs.args // {crossSystem= ...;})`).

Just for reference this is what I am using right now and this function would be improvement in my eyes:
```
          pkgsBuildNuttx =
            (import final.path {
              localSystem = final.buildPlatform.system;
              crossSystem = {
                config = "arm-none-eabihf";
                libc = "newlib";
                gcc = {
                  arch = "armv7e-m";
                  fpu = "vfpv3-d16";
                };
                inherit (final) overlays;
              };
            })
            .buildPackages;
```

My primary argument is that it just makes sense to me to have something like this available when `pkgCross` for example already is. You can use the same argument for that as well: you can take `lib.systems.examples`, and that works fine, so why have that `map` in the code?
