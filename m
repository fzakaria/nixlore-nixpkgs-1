From: "tennysontbardwell" <tennysontbardwell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `rstudioWrapper` Breaks On MacOS in `buildenv` unless it is alone
Date: Mon, 10 Mar 2025 18:04:42 +0000
Message-ID: <388770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388770
X-GitHub-Login: tennysontbardwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

`rStudioWrapper` breaks whenever it is installed into a flake's `buildenv`. I am not a nix expert, so it is possible that I am abusing the `buildenv` property and this is expected. It seems like it can be added to `devShells` without issue.

To avoid the xyproblem: I simply want to be able to launch Rstudio from the command line on my mac, preferably while also having R installed, and both having a set of R-packages. I have thus far been using `nix profile upgrade nix` to install this flake and then sourcing `/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh` which seems to add `/Users/tennyson/.nix-profile/bin/` to my PATH.

### Steps to reproduce

1. Install nix on macos via https://zero-to-nix.com/start/install
2. Copy the `flake.nix` and `flake.lock` below
3. Run `nix build .` => Success
4. Un-comment `cmatrix` (or use any other package, such as `git`)
5. Run `nix build .` => Fail

My `flake.nix`:
```
# installed on mac via https://zero-to-nix.com/start/install
{

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs";
  };

  outputs = { self, nixpkgs }:
    let
      system = "aarch64-darwin";

      pkgs = import nixpkgs {
        inherit system;
      };

      myRStudio = pkgs.rstudioWrapper.override{ packages = with pkgs.rPackages; [ ggplot2 dplyr xts ]; };

      commonPaths = with pkgs;
        [
          myRStudio
          # cmatrix
        ];
      commonEnv = pkgs.buildEnv {
        name = "home-packages";
        paths = commonPaths;
      };
    in
    {
      packages.${system}.default = pkgs.buildEnv {
        name = "home-packages";
        paths = commonPaths;
      };

      devShells.${system}.default = pkgs.mkShell {
        buildInputs = commonPaths;
      };
    };
}
```
My `flake.lock`:
```
{
  "nodes": {
    "nixpkgs": {
      "locked": {
        "lastModified": 1740872034,
        "narHash": "sha256-GpLm/aCmymphq/mrWI8bnsEtC+xFyMjthnWMDQhiHE8=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "3996a40a27b07cbc6c9019c3c497ad919388f795",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "nixpkgs": "nixpkgs"
      }
    }
  },
  "root": "root",
  "version": 7
}
```
### Expected behaviour

A successful build

### Screenshots

_No response_

### Relevant log output
```console
$ nix build .
warning: Git tree '/Users/tennyson/repos/tennysontbardwell/dotfiles' is dirty
error: builder for '/nix/store/jbvaxy33gbzhmn0vc0n71dwmsfy0abb6-home-packages.drv' failed with exit code 2;
       last 2 log lines:
       > warning: creating dangling symlink `/nix/store/13g7r7686qmy1fwq9fmx49xwgdypcffb-home-packages//share' -> `/nix/store/032bmj0hgsxahsb1vl9y8g16ibajwylf-RStudio-2024.04.2+764-wrapper/share' -> `/nix/store/akswddnmc70pxbnn7baviam5d7ak1p5f-RStudio-2024.04.2+764/share'
       > error: collision between `/nix/store/cl4pz7qxq8h5vx6hi8dyjwv28d465nxg-cmatrix-2.0/share' and dangling symlink `/nix/store/032bmj0hgsxahsb1vl9y8g16ibajwylf-RStudio-2024.04.2+764-wrapper/share'
       For full logs, run 'nix log /nix/store/jbvaxy33gbzhmn0vc0n71dwmsfy0abb6-home-packages.drv'.

$ nix log /nix/store/jbvaxy33gbzhmn0vc0n71dwmsfy0abb6-home-packages.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/jbvaxy33gbzhmn0vc0n71dwmsfy0abb6-home-packages.drv^*'
warning: creating dangling symlink `/nix/store/13g7r7686qmy1fwq9fmx49xwgdypcffb-home-packages//share' -> `/nix/store/0>
error: collision between `/nix/store/cl4pz7qxq8h5vx6hi8dyjwv28d465nxg-cmatrix-2.0/share' and dangling symlink `/nix/st>


$ nix log '/nix/store/jbvaxy33gbzhmn0vc0n71dwmsfy0abb6-home-packages.drv^*'
warning: creating dangling symlink `/nix/store/13g7r7686qmy1fwq9fmx49xwgdypcffb-home-packages//share' -> `/nix/store/0>
error: collision between `/nix/store/cl4pz7qxq8h5vx6hi8dyjwv28d465nxg-cmatrix-2.0/share' and dangling symlink `/nix/st>
```
### Additional context

_No response_

### System metadata

$ nix-shell -p nix-info --run "nix-info -m"
unpacking 'github:NixOS/nixpkgs/2d9e4457f8e83120c9fdf6f1707ed0bc603e5ac9' into the Git cache...
these 2 paths will be fetched (0.01 MiB download, 0.10 MiB unpacked):
  /nix/store/b6c4gr52pv5df2wpdi7b0gkiqsfjm0sr-DarwinTools-1
  /nix/store/920c6q654ang4h351jq5a6nsvr44d9xz-nix-info
copying path '/nix/store/b6c4gr52pv5df2wpdi7b0gkiqsfjm0sr-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/920c6q654ang4h351jq5a6nsvr44d9xz-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.6`
 - nixpkgs: `/nix/store/8rv7qar60c9p7hzwfa02syvl4yzrgmsm-source`

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

Maintainers for `rstudio` (unwapped) are
- @ciil [Simon Lackerbauer](https://github.com/ciil) <[simon@lackerbauer.com](mailto:simon@lackerbauer.com)>
- @cfhammill [Chris Hammill](https://github.com/cfhammill) <[cfhammill@gmail.com](mailto:cfhammill@gmail.com)>

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/388770
