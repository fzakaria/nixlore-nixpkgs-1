From: "liarokapisv" <liarokapisv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discussion: Improving the state of CMake-based project devShells.
Date: Sun, 21 Jan 2024 20:18:36 +0000
Message-ID: <282681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282681
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One annoying issue with the current implementation of the cmake support is that there are many modifications to the `cmakeFlags` variable that are only visible within the cmake setup-hook.sh 's `configurePhase` hook.
As a result of this, one does not have access to the proper flags necessary in order to manually invoke CMake. This is especially annoying when cross-compiling since the flags basically act like a cmake toolchain file. The user is forced to basically duplicate the logic of the preamble of the `configurePhase` hook through a custom hook or perhaps by writing a custom toolchain file. One can always manually invoke the `genericBuilder` to get around this but this is both restrictive to the dev's workflow and also falls apart as soon as we want to use `mkShell` with `inputsFrom` instead of the direct derivation.

I think exposing the final `cmakeFlags` through a `postHook` or similar, would be an easy way to add this support while keeping things compatible. The user would simply pass `cmakeFlags` when invoking cmake directly.
This is already done for a limited set of toolchain-like CMake arguments due to being achieved through he default `cmakeFlags` within `stdenv` 's `make-derivation`.

I think that the better way is setting a `CMAKE_TOOLCHAIN_FILE` env variable pointing to a generated toolchain-file that would basically implement the various `preConfigure` preamble modifications as well as the default `make-derivation` ones that cater to cross-compiling. It would be a nice way to both limit the nix-specific magic when it comes to CMake integration and also improve dev shell workflows since it is automatically inspected by CMake.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282681
