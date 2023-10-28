From: "MatrixManAtYrService" <MatrixManAtYrService@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nim2Packages.nimble build fails: "git: not found"
Date: Sat, 28 Oct 2023 17:50:09 +0000
Message-ID: <264001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264001
X-GitHub-Login: MatrixManAtYrService
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm working on a nim project.  Although I am using `nim2Packages.buildNimPackage` to handle my builds (and it's working fine), I want `nimble` to also work so that nim devs who don't know nix can still contribute to my project.  For this I want `nimble` in my devshell so I can test it.

Here's my flake:
```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = {
    self,
    nixpkgs,
    flake-utils,
  }:
    flake-utils.lib.eachDefaultSystem (system: let
      pkgs = import nixpkgs {
        inherit system;
      };
    in rec
    {

      devShells.default = pkgs.mkShell {
        packages = [
          pkgs.nim2
          pkgs.nim2Packages.nimble
        ];
      };
    });
}
```

When I run `nix develop` I see this:
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/zygf3797sc4d7r4axhzkkc32q90r74y1-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
generating config.nims
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build job 0: nim compile  --parallelBuild:32 --outdir:/nix/store/106l9r4x825b8ycxij9spp9mq3i4a74r-nimble-0.14.2/bin src/nimb>
Hint: used config file '/nix/store/209h8xknfnkpk57nk63kmgvb0ibs4yw4-x86_64-unknown-linux-gnu-nim-wrapper-2.0.0/etc/nim/nim.c>
Hint: used config file '/nix/store/209h8xknfnkpk57nk63kmgvb0ibs4yw4-x86_64-unknown-linux-gnu-nim-wrapper-2.0.0/etc/nim/confi>
Hint: used config file '/build/source/config.nims' [Conf]
Hint: used config file 'src/nimble.nim.cfg' [Conf]
............................................................................................................................>
/build/source/src/nimblepkg/sha1hashes.nim(4, 38) Warning: use command `nimble install checksums` and import `checksums/sha1>
.........................................
/build/source/src/nimblepkg/options.nim(255, 14) Warning: Couldn't determine GIT hash: /bin/sh: git: not found [User]
...........
/nix/store/zv9w55sm45gmmwsp8v9zw1s61rbd2zdv-nim-unwrapped-2.0.0/nim/compiler/nimblecmd.nim(18, 39) Error: cannot open file: >
build phase failed
```

It looks like a simple matter of adding `git` to a build input somewhere, but I'm not sure where it should go.

### Expected behavior
The build should succeed and I should be able to run `nimble` from the dev shell.

### Notify maintainers
@ehmry 

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.26, NixOS, 23.05 (Stoat), 23.05pre480050.1a411f23ba2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(matt): `"nixos"`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264001
