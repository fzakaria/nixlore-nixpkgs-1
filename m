From: "apt-install-coffee" <apt-install-coffee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: addAttrsToDerivation seems broken
Date: Fri, 28 Jun 2024 07:32:09 +0000
Message-ID: <306953.c2196316155@nixpkgs.nixlore.dev>
In-Reply-To: <306953@nixpkgs.nixlore.dev>
References: <306953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306953#issuecomment-2196316155
X-GitHub-Login: apt-install-coffee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also running into the same issue when either applying stdenvAdapters to overlays or crossOverlays:

``` 
crossOverlays = [
        (final: prev: { stdenv = prev.stdenvAdapters.useMoldLinker prev.stdenv; })
        (final: prev: { stdenv = (prev.stdenvAdapters.withCFlags [ "-Os" "-flto" "-ffat-lto-objects" ] prev.stdenv); })
 ];
```

using them with replaceCrossStdenv:

```
config.replaceCrossStdenv = { buildPackages, baseStdenv }:
        (buildPackages.useMoldLinker
          (buildPackages.withCFlags [ "-Os" "-flto" "-ffat-lto-objects" ]
            baseStdenv)
  );
```

or changing env directly:

```
config.replaceCrossStdenv = { buildPackages, baseStdenv }:
        buildPackages.addAttrsToDerivation
          {
            env.NIX_CFLAGS_LINK = "-fuse-ld=mold";
            env.NIX_CFLAGS_COMPILE = "-Os -flto -ffat-lto-objects";
          }
          baseStdenv;
```

I was able to replicate @allsey87 's success with

```
config.replaceStdenv = { pkgs }:
        pkgs.addAttrsToDerivation
          {
            env.NIX_CFLAGS_LINK = "-fuse-ld=mold";
            env.NIX_CFLAGS_COMPILE = "-Os -flto -ffat-lto-objects";
          }
          pkgs.stdenv;
```

so perhaps the issue is in pkgs/stdenv/cross, since it strips config.replaceStdenv, but not overlays?
@allsey87 are you also cross compiling?
