From: "Sheepheerd" <Sheepheerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: request package Collections-C
Date: Sun, 13 Jul 2025 19:39:11 +0000
Message-ID: <424833.c3067262956@nixpkgs.nixlore.dev>
In-Reply-To: <424833@nixpkgs.nixlore.dev>
References: <424833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424833#issuecomment-3067262956
X-GitHub-Login: Sheepheerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would be incredible. Also, I am willing to keep it maintained. I have a derivation that could be pushed to the pkgs currently. I've tried adding it to my development flake but it does not seem to be picked up by gcc or clangd. This is the flake that I have currently but I think it is missing something. 

```nix

{
  description = "C development flake";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs = inputs:
    let
      supportedSystems =
        [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
      forEachSupportedSystem = f:
        inputs.nixpkgs.lib.genAttrs supportedSystems
        (system: f { pkgs = import inputs.nixpkgs { inherit system; }; });

      collections-c = { pkgs }:
        pkgs.stdenv.mkDerivation rec {
          pname = "collections-c";
          version = "unstable-2025-07-13";

          src = pkgs.fetchFromGitHub {
            owner = "srdja";
            repo = "Collections-C";
            rev = "3920f28431ecf82c9e7e78bbcb60fe473d87edf9";
            sha256 = "sha256-rN49u9rWrJFk6xloyFHUaHQjHK8dhiEhGdavBHPXth4=";
          };
          nativeBuildInputs = [ pkgs.cmake ];
          buildInputs = [ ];
          meta = with pkgs.lib; {
            description = "A library of generic data structures for C";
            homepage = "https://github.com/srdja/Collections-C";
            license = licenses.lgpl3;
            platforms = platforms.all;
          };
        };
    in {
      devShells = forEachSupportedSystem ({ pkgs }: {
        default = pkgs.mkShell.override { } {
          packages = with pkgs;
            [
              # c libraries in nixpkgs
              libmicrohttpd
              sqlite

              # Development tools
              clang-tools
              astyle
              cmake
              codespell
              conan
              cppcheck
              doxygen
              gtest
              lcov
              vcpkg
              vcpkg-tool

              # Add Collections-C
              (collections-c { inherit pkgs; })
            ] ++ (if system == "aarch64-darwin" then [ ] else [ gdb ]);
        };
      });
    };
}

```
