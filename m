From: "Doridian" <Doridian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: valkey
Date: Mon, 11 May 2026 22:19:49 +0000
Message-ID: <387010.c4425629313@nixpkgs.nixlore.dev>
In-Reply-To: <387010@nixpkgs.nixlore.dev>
References: <387010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387010#issuecomment-4425629313
X-GitHub-Login: Doridian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@Doridian](https://github.com/Doridian) May I ask you to go more into detail? I tried this overlay, but I am still running into that test.
> 
> ```
>     aiocache = prev.pythonPackages.aiocache.overrideAttrs (old: {
>       doCheck = false;
>       disabledTests = old.disabledTests ++ [ "dual-channel-replication" ];
>     });
> ```

Sure, my override doesn't directly overideAttrs, it uses a nixpkgs overlay like so and also overrides from the "outside in":
```
  config.nixpkgs.pkgs = import nixpkgs {
    system = systemArch;
    config = nixPkgConfig;
    overlays = [
      (final: prev: {
        python3 = prev.python3.override {
          packageOverrides = pfinal: pprev: {
            aiocache = pprev.aiocache.overridePythonAttrs (_: {
              doCheck = false; # TODO: Remove once https://github.com/NixOS/nixpkgs/issues/387010
            });
          };
        };
      })
    ];
  };
```

Might not work 100% standalone as my config has grown around using `readOnlyPkgs` as well.

If you need more reference, here's the file in my codebase where I do this: https://git.foxden.network/FoxDen/core/src/branch/main/nix/modules/nixos/packages.nix#L47-L88
