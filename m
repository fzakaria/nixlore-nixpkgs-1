From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installed llvmPackages.libcxxClang is not able to find it's own C++ lib
Date: Sun, 15 Dec 2024 09:40:50 +0000
Message-ID: <365325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365325
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

libcxxClang installed with the `nix profile install nixpkgs#llvmPackages.libcxxClang` is not able to link C++ code, showing an error about `bin/ld: cannot find -lc++: No such file or directory`. Yet it works when compiling in `nix-shell -p llvmPackages.libcxxClang` - so there is something in the setup hooks that makes it work.

But `libstdcxxClang` works always, in both of the above situations.

So both `libcxxClang` and `libstdcxxClang` are produced with `wrapCCWith`, but  they are not functionally equivalent.

## Steps To Reproduce

There are four packages in the example `flake.nix`, that can be invoked so:
```sh
nix run .#working-1
nix run .#working-2
nix run .#working-3
nix run .#broken-1
```
The difference between `working-3` and `broken-1` is that in the latter `libcxxClang` is not included into `nativeBuildInputs`, so its hooks are not being executed - making  it comparable to what happens with installing package into the user environment.

Here is the `flake.nix`:
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs?rev=3e2f5ef1a68b651d8e414e60969a8972cf5f0725";

  outputs = {nixpkgs, ...}:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
      test-cpp = pkgs.writeText "test.cpp" ''
        #include <format>
        #include <iostream>
        int main(int argc, char** argv) {
          std::cout << std::format("Hello, {}!", "world");
        }
      '';

      mkTest =
        {
          clang,

          # Whether `clang` above should be added to
          #   `nativeBuildInputs` (i.e. its hooks will be executed)
          # Otherwise that `clang` is only being used directly in
          #   `buildPhase` (so it's effect is comparable with
          #   `nix  profile install nixpkgs#llvmPackages_19.libcxxClang`).
          run-clang-hooks,
          ...
        }: pkgs.stdenv.mkDerivation {
          name = "test";
          nativeBuildInputs = pkgs.lib.optional run-clang-hooks clang;
          src = test-cpp;
          phases = ''buildPhase'';
          buildPhase = ''
          mkdir -p $out/bin/
          ${clang}/bin/clang++ -std=c++23 -o $out/bin/test $src
        '';
          meta.mainProgram = "test";
        };

    in {
      packages."${system}" = {
        working-1 = mkTest { clang = pkgs.llvmPackages.libstdcxxClang; run-clang-hooks = true; };
        working-2 = mkTest { clang = pkgs.llvmPackages.libstdcxxClang; run-clang-hooks = false; };

        working-3 = mkTest { clang = pkgs.llvmPackages.libcxxClang; run-clang-hooks = true; };

        # bin/ld: cannot find -lc++: No such file or directory
        broken-1 = mkTest { clang = pkgs.llvmPackages.libcxxClang; run-clang-hooks = false; };
      };
    };
}
```
## Expected behavior

`libcxxClang` should work when installed into user's profile.

## Notify maintainers

@NixOS/llvm

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365325
