From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: resholve: When an overlay replaces `resholve`, `resholve.writeScriptBin` is unaffected
Date: Fri, 20 Jun 2025 14:37:35 +0000
Message-ID: <418458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418458
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I can use an overlay to replace Nixpkgs’s `resholve` package with a different package. When I do this, I would expect `resholve.writeScriptBin` to use the version of resholve that I specified in the overlay. In reality, it just continues to use the original version of resholve.

### Steps to reproduce

1. Create a file named `shell.nix` that contains the following Nix expression:

    ```nix
    # This file is dedicated to the public domain using 🅭🄍1.0:
    # <https://creativecommons.org/publicdomain/zero/1.0>.
    let
      nixpkgsCommit = "46d0f8a781780156a73bfdc82d2c81595061b888";
      nixpkgsTarball = builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsCommit}.tar.gz";
        sha256 = "1w2ypr4rqsgrjfxkkxwx5xlp8v24x5pkhfhz4kn79hky31amriq0";
      };
      overlay = self: super: let
        patch = self.writeText "0001-Make-resholve-always-fail.patch" ''
          From 56256053b774c6bfed3cb0b0cb05b840cbff72ab Mon Sep 17 00:00:00 2001
          From: Jason Yundt <jason@jasonyundt.email>
          Date: Mon, 7 Jul 2025 06:40:11 -0400
          Subject: [PATCH] Make resholve always fail

          ---
           resholve | 3 +++
           1 file changed, 3 insertions(+)

          diff --git a/resholve b/resholve
          index d817e53..5dfec21 100755
          --- a/resholve
          +++ b/resholve
          @@ -1,4 +1,5 @@
           #!/usr/bin/env python2
          +# This Python file uses the following encoding: utf-8
           from __future__ import print_function

           from _resholve import strings
          @@ -7,6 +8,8 @@ from _resholve.version import __version__
           DIRECTIVE_FORMAT = "3"

           import sys
          +print("Failing on purpose in order to showcase this issue…")
          +sys.exit(1)
           import os
           import StringIO
           import io
          --
          2.49.0
        '';
      in {
        resholve = super.resholve.overrideAttrs {
          patches = [ patch ];
        };
      };
      pkgs = import nixpkgsTarball {
        overlays = [ overlay ];
        config.permittedInsecurePackages = [ "resholve-0.10.6" ];
      };

      exampleScript = ''
        cat --version
      '';
      resholvedUsingNixAPI = pkgs.resholve.writeScriptBin "resholved-using-nix-api" {
        interpreter = pkgs.lib.meta.getExe pkgs.bash;
        inputs = [
          pkgs.coreutils
        ];
      } exampleScript;
      resholvedUsingCLI =
        let
          inherit (pkgs.lib.strings) escapeShellArg;
          name = "resholved-using-cli";
          interpreter = pkgs.lib.meta.getExe pkgs.bash;
          scriptDependencies = [ pkgs.coreutils ];
          pathList = pkgs.lib.makeBinPath scriptDependencies;
          lore = pkgs.binlore.collect {
            drvs = scriptDependencies;
          };
        in
        pkgs.runCommandWith
          {
            inherit name;
            derivationArgs.nativeBuildInputs = [ pkgs.resholve ];
          }
          ''
            mkdir --parents "$out/bin"
            readonly script_path="$out/bin/"${escapeShellArg name}
            printf '%s' ${escapeShellArg exampleScript} > "$script_path"
            resholve \
              --interpreter ${escapeShellArg interpreter} \
              --path ${escapeShellArg pathList} \
              --lore ${escapeShellArg lore} \
              --overwrite \
              "$script_path"
            chmod +x "$script_path"
          '';
    in
    pkgs.mkShellNoCC {
      name = "shell-for-testing-resholve-override";
      packages = [
        resholvedUsingNixAPI
        resholvedUsingCLI
      ];
    }
    ```
    (Edit: The above Nix expression has been edited. The Nix expression that I used when I originally reported is no longer a good showcase of this bug [now that resholve has been updated](https://github.com/NixOS/nixpkgs/pull/419005).)

1. Try to start the shell from that file by running this command:

    ```bash
    nix-shell --keep-going <path to shell.nix>
    ```
### Expected behaviour

Both `resholved-using-nix-api` and `resholved-using-cli` fail to build.

### Screenshots

_No response_

### Relevant log output
```console
$ nix-shell --keep-going shell.nix 
this derivation will be built:
  /nix/store/1n8yi82ladrq2xcabvg0d0gxl2x4k7j2-resholved-using-cli.drv
building '/nix/store/1n8yi82ladrq2xcabvg0d0gxl2x4k7j2-resholved-using-cli.drv'...
Failing on purpose in order to showcase this issue…
error: builder for '/nix/store/1n8yi82ladrq2xcabvg0d0gxl2x4k7j2-resholved-using-cli.drv' failed with exit code 1;
       last 1 log lines:
       > Failing on purpose in order to showcase this issue…
       For full logs, run:
         nix-store -l /nix/store/1n8yi82ladrq2xcabvg0d0gxl2x4k7j2-resholved-using-cli.drv
$
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.8, NixOS, 25.05 (Warbler), 25.05.802746.7282cb574e06`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/030zwnyrng6gx425qdzmvdi9aqasi27m-nixos-25.05/nixos`

### Notify maintainers

@abathur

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
GitHub: https://github.com/NixOS/nixpkgs/issues/418458
