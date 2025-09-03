From: "skittishdev" <skittishdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clangd can't find stdlib headers when run in darwin stdenv
Date: Wed, 03 Sep 2025 17:41:43 +0000
Message-ID: <354768.c3250178522@nixpkgs.nixlore.dev>
In-Reply-To: <354768@nixpkgs.nixlore.dev>
References: <354768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354768#issuecomment-3250178522
X-GitHub-Login: skittishdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yay! Overriding `stdenv` like so, and it now works as expected! Notice how I don't include `clang_20` but only include `clang-tools` with my `nativeBuildInputs` (I am using _21 just so I can be sure I'm getting the right version from my flake). My `nix develop` shell now shows that it's using `clang_21`, so that's good. 

```nix
devShells = forAllSystems (
      system: let
        pkgs = nixpkgs.legacyPackages.${system};
        # pkgs-unstable = nixpkgs-unstable.legacyPackages.${system};
      in {
        default = pkgs.mkShell.override {
          stdenv = pkgs.llvmPackages_21.stdenv;
        } {
          nativeBuildInputs = [
            # pkgs.clang_20
            pkgs.llvmPackages_21.clang-tools
            # pkgs.lldb_20
            pkgs.cmake
            pkgs.pkg-config
...
...

```
