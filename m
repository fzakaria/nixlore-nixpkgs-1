From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fpc` in a derivation bypasses the linker wrapper on macOS when `sandbox = false`, resulting in link errors
Date: Fri, 01 Nov 2024 21:59:25 +0000
Message-ID: <352655.c2452646840@nixpkgs.nixlore.dev>
In-Reply-To: <352655@nixpkgs.nixlore.dev>
References: <352655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352655#issuecomment-2452646840
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Figured out what's going on - on the GitHub runner, Xcode.app is installed (not just the Command Line Tools) and because `sandbox` defaults to `false` on macOS, `fpc` was able to see the linker inside Xcode and use it before even trying the `PATH`. Passing `-FD${lib.getBin stdenv.cc}/bin` (**Edit**: and `-XR/`) to `fpc` seems to override that and make it use the wrappers, even without changing the `sandbox` setting.

You can make a simple wrapper to automatically add that to every `fpc` call by doing:
```nix
let
    fpc-wrapper = symlinkJoin {
        name = "${lib.getName fpc}-wrapper-${lib.getVersion fpc}";
        paths = [fpc];
        nativeBuildInputs = [makeBinaryWrapper];
        postBuild = ''
            wrapProgram "$out"/bin/fpc --add-flags '-FD${lib.getBin stdenv.cc}/bin -XR/'
        '';
    };
in stdenv.mkDerivation {
    /* ... */
    nativeBuildInputs = [fpc-wrapper];
    /* ... */
}
```

I'll leave this open in case it's anything you think needs to be handled automatically somehow, but I'll understand if you decide to close as invalid.
