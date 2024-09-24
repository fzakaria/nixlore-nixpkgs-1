From: "IGJoshua" <IGJoshua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.mingwW64.buildPackages.libblocksruntime
Date: Tue, 24 Sep 2024 15:19:14 +0000
Message-ID: <338989.c2371612369@nixpkgs.nixlore.dev>
In-Reply-To: <338989@nixpkgs.nixlore.dev>
References: <338989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338989#issuecomment-2371612369
X-GitHub-Login: IGJoshua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get this to build with a pkgs version with this overlay:
```nix
(final: prev: {
  libblocksruntime = prev.libblocksruntime.overrideAttrs {
    configurePhase = ''
      export CC=${final.clang}/bin/x86_64-w64-mingw32-clang
      export CXX=${final.clang}/bin/x86_64-w64-mingw32-clang++
    '';
  };
})
```
Note that since this overlay relies on mingw clang, it means that this overlay can *only* be applied to a fresh nixpkgs where this libblocksruntime will only be used from pkgsCross.mingwW64.buildPackages and not from the main pkgs.
