From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fpc-3.2.2 - darwin, but only in CI?
Date: Wed, 27 Nov 2024 00:20:36 +0000
Message-ID: <358328.c2502327229@nixpkgs.nixlore.dev>
In-Reply-To: <358328@nixpkgs.nixlore.dev>
References: <358328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358328#issuecomment-2502327229
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I add `-t` to `NIX_LDFLAGS`, it looks like my local build is picking up `//usr/lib//libc.dylib` [sic] as `-lc`. Presumably that fails on newer systems where all the libraries exist only in the dyld cache. Back in a04d33c0c3f1a59a2c1cb0c6e34cd24500e5a1dc (which is what my local `nixpkgs` channel is on - waiting to fully update until I can figure this out), it instead uses a `.tbd` file[^tbdpath] from the store, on both my machine and GitHub Actions. A bunch of other libraries are doing the same thing - loading from `/usr/lib/system/lib*.dylib` locally (and failing on GitHub) with the current Nixpkgs, using `.tbd`s from the store on the old version. I'm guessing this has something to do with the recent `apple_sdk` restructuring, but I don't know enough about how any of that works to track it down further at this point.

[^tbdpath]: `/nix/store/6sqx120cqlp20k69fp5al6aji6rri5k0-apple-sdk-10.12.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/lib/libc.tbd`

[Here's an example of trying to build against both versions of Nixpkgs.](https://github.com/Rhys-T/nur-packages/actions/runs/12041083340/job/33572246598) To try building locally:
```sh
nix build 'github:Rhys-T/nur-packages?ref=6137a75f907f2ee8fc83c336c94aed15926b834d#fpc'
```
But if I'm right about why it works on my machine and not GitHub, you'll need to be on Catalina or earlier for that to actually build.

**Edit**: This derivation seems to correctly use `.tbd` files from the store whether I use a04d33c0c3f1a59a2c1cb0c6e34cd24500e5a1dc or nixpkgs-unstable, at least locally:
```nix
stdenv.mkDerivation {
    name = "TEST";
    dontUnpack = true;
    buildPhase = ''
        clang -otestbin -x c -Wl,-t - <<< $'#include <stdio.h>\nint main() { printf("hello\\n"); return 0; }' | tee test.log
    '';
    installPhase = ''
        install -Dm755 testbin $out/bin/testbin
        install -Dm644 test.log $out/share/TEST/test.log
    '';
}
```
