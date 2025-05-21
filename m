From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ghidra: gdb does not work
Date: Wed, 21 May 2025 09:53:55 +0000
Message-ID: <408548.c2897344072@nixpkgs.nixlore.dev>
In-Reply-To: <408548@nixpkgs.nixlore.dev>
References: <408548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408548#issuecomment-2897344072
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this issue, along with [another one](https://github.com/NixOS/nixpkgs/issues/393241),  is resolved by simply updating the debug script references in the main Ghidra package. This overlay:
```Nix
final: prev: {
  ghidra =
    (prev.ghidra.override {
      openjdk21 = prev.jetbrains.jdk;
    }).overrideAttrs
      (oldAttrs: rec {
        postFixup =
          oldAttrs.postFixup or ""
          + ''
            substituteInPlace $out/lib/ghidra/support/launch.properties \
              --replace-fail '-Dsun.java2d.uiScale=1' '-Dsun.java2d.uiScale=2'

            find "$out/lib/ghidra/Ghidra/Debug" -type f -name '*.sh' \
              -exec sed -i "s|PYTHONPATH=\$GHIDRA_HOME|PYTHONPATH=$out/lib/ghidra|g" {} +
          '';
      });
}
```
makes debugging work for me (the key part is the `PYTHONPATH` fix). I also have something similar to [programs.ghidra.gdb](https://search.nixos.org/options?channel=unstable&show=programs.ghidra.gdb&from=0&size=50&sort=relevance&type=packages&query=programs.ghidra) enabled, so gdb detects relevant python packages.

@vringar originally suggested this approach in https://github.com/NixOS/nixpkgs/pull/398970#issuecomment-2807604679. Not sure why it wasn’t completed - maybe some other features or plugins break?
