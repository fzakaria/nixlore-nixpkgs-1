From: "turtton" <turtton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: fix remote development server
Date: Sat, 19 Oct 2024 23:10:09 +0000
Message-ID: <284857.c2424279396@nixpkgs.nixlore.dev>
In-Reply-To: <284857@nixpkgs.nixlore.dev>
References: <284857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284857#issuecomment-2424279396
X-GitHub-Login: turtton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking forward to seeing this PR merged.
Btw, I noticed that this cannot be applied as a patch to unstable branch. Does anyone know a solution?

flake.nix
```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    { nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        originpkgs = import nixpkgs { inherit system; };
        patchedpkgs = originpkgs.applyPatches {
          name = "nixpkgs-patched";
          src = nixpkgs;
          patches = map originpkgs.fetchpatch [
            {
              meta.drescription = "Fix jetbrains remote-dev-server";
              url = "https://github.com/NixOS/nixpkgs/pull/284857.patch";
              hash = "sha256-0Pqq+UZg1zVhIWKp/k/rRnAor5Lt7Sr/EreWIM3mmg8=";
            }
          ];
        };
        pkgs = import patchedpkgs { inherit system; };
      in
      {
        devShells.default = pkgs.mkShell {
          packages = [ pkgs.jetbrains.idea-community ];
        };
      }
    );
}
```
Log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/69bhrhj8imx84l6zvdz0zmh3qc8ykwvd-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/d1p03xr3wrl08g93mx0qjff2avnwxb5i-284857.patch
patching file pkgs/applications/editors/jetbrains/patches/jetbrains-remote-dev.patch
Hunk #1 FAILED at 1.
Hunk #2 FAILED at 9.
2 out of 2 hunks FAILED -- saving rejects to file pkgs/applications/editors/jetbrains/patches/jetbrains-remote-dev.patch.rej
patching file pkgs/applications/editors/jetbrains/patches/jetbrains-remote-dev.patch
Hunk #1 FAILED at 1.
1 out of 1 hunk FAILED -- saving rejects to file pkgs/applications/editors/jetbrains/patches/jetbrains-remote-dev.patch.rej
patching file pkgs/applications/editors/jetbrains/patches/jetbrains-remote-dev.patch
Hunk #1 FAILED at 13.
1 out of 1 hunk FAILED -- saving rejects to file pkgs/applications/editors/jetbrains/patches/jetbrains-remote-dev.patch.rej
```
