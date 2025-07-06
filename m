From: "biscotty666" <biscotty666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rstudio: fails to launch
Date: Sun, 06 Jul 2025 15:44:39 +0000
Message-ID: <422962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422962
X-GitHub-Login: biscotty666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

As of this morning, I am unable to launch rstudio. It fails with

```
❯ rstudio
[10077:0706/092223.868431:ERROR:ui/gl/init/gl_factory.cc:103] Requested GL implementation (gl=none,angle=none) not found in allowed implementations: [(gl=egl-angle,angle=default)].
[10077:0706/092223.869340:ERROR:components/viz/service/main/viz_main_impl.cc:183] Exiting GPU process due to errors during initialization
/bin/sh: line 1: /usr/bin/which: No such file or directory
Segmentation fault (core dumped)
```

### Steps to reproduce

Using this flake:

```
{
  description = "A basic flake with a shell for R";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  inputs.systems.url = "github:nix-systems/default";
  inputs.flake-utils = {
    url = "github:numtide/flake-utils";
    inputs.systems.follows = "systems";
  };

  outputs =
    { nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        devShells.default = pkgs.mkShell {
          nativeBuildInputs = [ pkgs.bashInteractive ];
          buildInputs = with pkgs; [
            R
            quarto
            chromium
            pandoc
            texlive.combined.scheme-full
            rstudio
            (with rPackages; [
              quarto
              pagedown
              tidyverse
              bookdown
            ])
          ];
        };
      }
    );
}
```
run `nix develop` then `rstudio`.

### Expected behaviour

rstudio launches

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

My system follows unstable, but rstudio is not installed system-wide, only via flakes in relevant directories. I tried changing the flake to use stable packages, but got the same error. 

Since yesterday, I performed the following update:

```
Date:   Sun Jul 6 08:42:46 2025 -0600

    flake.lock: Update

    Flake lock file updates:

    • Updated input 'home-manager':
        'github:nix-community/home-manager/36c57c6a1d03a5efbf5e23c04dbe21259d25f992?narHash=sha256-%2BLKghTO5wWBcR/MJAeoSarWR7c7dO6GyA8%2BjM8DHV08%3D' (2025-07-05)
      → 'github:nix-community/home-manager/153e680c4263fbd8fa416ef5b8ef13397e02fd2f?narHash=sha256-EdrrsS7Z7zhOLMJ6TPo54fQTJN8q4AZc0ix1I04kefs%3D' (2025-07-06)
    • Updated input 'nixpkgs':
        'github:nixos/nixpkgs/3016b4b15d13f3089db8a41ef937b13a9e33a8df?narHash=sha256-P/SQmKDu06x8yv7i0s8bvnnuJYkxVGBWLWHaU%2Btt4YY%3D' (2025-06-30)
      → 'github:nixos/nixpkgs/5c724ed1388e53cc231ed98330a60eb2f7be4be3?narHash=sha256-xVNy/XopSfIG9c46nRmPaKfH1Gn/56vQ8%2B%2BxWA8itO4%3D' (2025-07-04)
    • Updated input 'nixvim':
        'github:nix-community/nixvim/239d331bb48673dfd00d7187654892471cd60d44?narHash=sha256-26NgRXwhNM2x4hrok0C3CqSf2v0vi9byONNON5PzbHQ%3D' (2025-07-02)
      → 'github:nix-community/nixvim/19aab2f935171faa6efd10282138706775543bad?narHash=sha256-IrOptHaLYSCpSH5M0LcMG6xUKzYqUR7xefylYEWN0sg%3D' (2025-07-06)
    • Updated input 'yazi':
        'github:sxyazi/yazi/ec7eb3e41663fd3654bd0995dd8d451bcc64fe18?narHash=sha256-/pB2YpF8BG4zURq4v%2BM/%2BTW3fUIekm5qephBzlrw2pw%3D' (2025-07-03)
      → 'github:sxyazi/yazi/917e1f54a10445f2e25147c4b81a3c77d8233632?narHash=sha256-h7vE7KQvHIPaPik7Ze818dy/G4YQRWVFqNyxqcBAEwI%3D' (2025-07-06)
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.11 (Xantusia), 25.11.20250704.5c724ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/cd7fkv2r1nflz758r8bsnqfvkq7f72wj-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/422962
