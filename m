From: "skittishdev" <skittishdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clangd can't find stdlib headers when run in darwin stdenv
Date: Sun, 31 Aug 2025 02:05:44 +0000
Message-ID: <354768.c3239679756@nixpkgs.nixlore.dev>
In-Reply-To: <354768@nixpkgs.nixlore.dev>
References: <354768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354768#issuecomment-3239679756
X-GitHub-Login: skittishdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,
I'm facing the same issue with `stdbool.h` not found for MacOS. I tried using `staging-next`, and tried including `clang-tools` as suggested in the comments above, but that doesn't seem to help. Building with clang is fine, but clangd checks fail (just as in the original issue - which is causing problems for my LSP client).

### compile_commands.json (excerpt)
```json
{
  "directory": "<path>/build/tests",
  "command": "/nix/store/zzx6cfl99zknfrj9v7lmrshwzslfjv26-clang-wrapper-19.1.7/bin/clang  -I<path>/include  -arch arm64 -isysroot /nix/store/rhlyld20zdzdi5wghb4b12gw52s9whr9-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=11.3   -I/nix/store/4imrr3x1b5c3yprk191lpnrb57s706cv-criterion-2.4.2-dev/include -o CMakeFiles/test_alloc_and_free.dir/test_alloc_and_free.c.o -c <path>/tests/test_alloc_and_free.c",
  "file": "<path>/tests/test_alloc_and_free.c",
  "output": "tests/CMakeFiles/test_alloc_and_free.dir/test_alloc_and_free.c.o"
}
```
When I checked `/nix/store/rhlyld20zdzdi5wghb4b12gw52s9whr9-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include`, I didn't see `stdbool.h` in there, though I did find `stdlib.h` in there.

Potentially orthogonal side-quest: Why is apple-sdk_11 used here? I use nix-darwin and specifically requested apple-sdk_15, but that's not getting picked up here for some reason?

### My flake.nix

I tried using combinations with`pkgs.clang`, `pkgs.llvmPackages_20.clang-tools`, but that didn't help either.
```nix
{
  inputs = {
    nixpkgs = {
      url = "github:NixOS/nixpkgs/staging-next";
    };
  };
  outputs = {
    self,
    nixpkgs,
    ...
  }@inputs: let
    inherit (self) outputs;

    forAllSystems = nixpkgs.lib.genAttrs [
      "x86_64-linux"
      "aarch64-darwin"
    ];
  in {
    devShells = forAllSystems (
      system: let
        pkgs = nixpkgs.legacyPackages.${system};
      in {
        default = pkgs.mkShell {
          nativeBuildInputs = [
            pkgs.clang_20
            pkgs.clang-tools
            pkgs.lldb
            pkgs.cmake
            pkgs.pkg-config
            pkgs.criterion.dev
          ];
        };
      }
    );
  };
}

```
