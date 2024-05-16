From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.animations-nvim: update overrides
Date: Thu, 16 May 2024 21:40:11 +0000
Message-ID: <307026.c2116235616@nixpkgs.nixlore.dev>
In-Reply-To: <307026@nixpkgs.nixlore.dev>
References: <307026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307026#issuecomment-2116235616
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a `dofile`-less solution working by building a vim plugin out of the same source as the luaPackage, but since the middleclass.lua file is in the root and not in the lua folder (see https://github.com/kikito/middleclass/blob/master/middleclass.lua), nvim won't load it. To fix this I moved the lua file to a new lua directory.
```nix
  animation-nvim = super.animation-nvim.overrideAttrs (oldAttrs: {
    dependencies = [
      (buildVimPlugin {
        pname = "middleclass-nvim";
        version = "unstable";
        src = luaPackages.middleclass.src;
        buildPhase = ''
          mkdir lua
          mv middleclass.lua lua
        '';
      })
    ];
  });
```

But at this point it would be simpler to just add the middleclass fork as a vim plugin which solves the latter problem without additional patching.

@hmajid2301 if you like this solution, do you want to implement it or should I create a PR?
