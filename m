From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godot-mono: Couldn't find a valid ICU package installed on the system
Date: Mon, 31 Mar 2025 21:43:16 +0000
Message-ID: <393332.c2767485075@nixpkgs.nixlore.dev>
In-Reply-To: <393332@nixpkgs.nixlore.dev>
References: <393332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393332#issuecomment-2767485075
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting.  It looks like it's attempting to load the correct library, but then it gives up and continues to search for earlier versions:

```
    368944:     calling init: /nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicuuc.so.76
    368944:
    368944:     opening file=/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicuuc.so.76 [0]; direct_opencount=1
    368944:
    368944:     /nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicuuc.so.76: error: symbol lookup error: undefined symbol: u_strlen (fatal)
    368944:
    368944:     file=/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicui18n.so.76 [0];  dynamically loaded by /nix/store/1nqkg50ljc7rxvhg58f8iws7nqb5mwxa-dotnet-sdk-8.0.114/share/dotnet/shared/Microsoft.NETCore.App/8.0.14/libcoreclr.so [0]
    368944:     file=/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicui18n.so.76 [0];  generating link map
    368944:       dynamic: 0x00007f99d07af780  base: 0x00007f99d0400000   size: 0x00000000003b23d8
    368944:         entry: 0x00007f99d0400000  phdr: 0x00007f99d0400040  phnum:                 10
    368944:
    368944:     /nix/store/mhd0rk497xm0xnip7262xdw9bylvzh99-gcc-13.3.0-lib/lib/libstdc++.so.6: error: version lookup error: version `CXXABI_1.3.15' not found (required by /nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicui18n.so.76) (fatal)
    368944:
    368944:     file=/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicui18n.so.76 [0];  destroying link map
    368944:
    368944:     calling fini: /nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicuuc.so.76 [0]
    368944:
    368944:
    368944:     calling fini: /nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicudata.so.76 [0]
```

I guess you're somehow loading a libstdc++ (gcc 13) that's not compatible with ICU.  I think it's from mesa:

```
file=libstdc++.so.6 [0];  needed by /nix/store/r2lacrw467dk6l9fwfis01khkpz037h6-mesa-24.2.8/lib/libgallium-24.2.8.so [0]
```

There's an old issue about similar problems: https://github.com/NixOS/nixpkgs/issues/95808.  I _thought_ this was avoided these days by statically linking stdc++, but I don't see that in the mesa package, and mine are also dynamically linked.

In theory you could work around this by building drivers from the same branch of nixpkgs as godot/dotnet, and select them explicitly using `VK_DRIVER_FILES` (I'm not sure how to do that exactly with OpenGL).  You might want to just update your whole system.
