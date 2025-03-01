From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?icewm:_`/etc/icewm/menu`_doesn=E2=80=99t_add_to_the_IceWM_menu?=
Date: Sat, 01 Mar 2025 00:55:17 +0000
Message-ID: <385959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385959
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I have a NixOS module that uses `/etc/nixos/menu` to add some shortcuts to IceWM’s menu. With older versions of Nixpkgs, the module works fine. With newer versions of Nixpkgs, that file doesn’t add to the menu. Instead, the file makes removes all of the applications from the IceWM menu.

### Steps to reproduce

1. Create a file named `shell.nix` that contains the following:

    ```nix
    let
      nixpkgsRepo = builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/ae4c24cb897d1c9a5419b88f16c32402fba27d63.tar.gz";
        sha256 = "0q2p5pi863hailsraaz1hsqai1lm01sci5pyhvd91psbb520fdla";
      };
      pkgs = import nixpkgsRepo { };
    
      exampleDesktopItem = pkgs.makeDesktopItem {
        name = "example-desktop-item";
        desktopName = "xcalc";
        exec = pkgs.lib.meta.getExe pkgs.xorg.xcalc;
      };
    
      exampleIcewmMenuFile = pkgs.runCommandNoCC "icewm-menu-file" {
        buildInputs = [ pkgs.icewm ];
      } ''
        ${pkgs.lib.strings.toShellVar "data_dirs" "${exampleDesktopItem}/share"}
        XDG_DATA_DIRS="$data_dirs" icewm-menu-fdo --output="$out"
      '';
    
      exampleTest = pkgs.testers.runNixOSTest {
        name = "example-test";
        nodes.graphicalMachine = { modulesPath, ... }: {
          imports = [
            "${modulesPath}/../tests/common/x11.nix"
          ];
          environment.etc."icewm/menu".source = exampleIcewmMenuFile;
          test-support.displayManager.auto.user = "root";
        };
        testScript = ''
          raise ValueError("This test is not fully automated. You must run this test in interactive mode.")
        '';
      };
    in pkgs.mkShellNoCC {
      name = "shell-for-running-example-test";
      packages = [ exampleTest.driverInteractive ];
      shellHook = ''
        exec nixos-test-driver
      '';
    }
    ```
1. Start the interactive test driver by running this command:

    ```
    nix-shell <path-to-shell.nix>
    ```
1. Once the interactive test driver finishes starting, start the VM by running this command:

    ```python
    start_all()
    ```
1. Once the VM finish booting, open the IceWM menu by clicking on the IceWM button in the lower left corner.

1. Check to see if there’s a shortcut for xcalc in the menu.

1. Once you’re done using the test VM, find the terminal window on your host machine that you ran the interactive test driver in.

1. Stop the interactive test driver by running this command:

    ```python
    quit()
    ```
### Expected behaviour

There’s supposed to be a shortcut for xcalc.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

It looks like this regression was introduced in #384394.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.4, NixOS, 24.11 (Vicuna), 24.11.714876.5d7db4668d7a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

This package doesn’t have any maintainers at the moment, but I do know that @Yarny0 reviewed [the most recent IceWM pull request](https://github.com/NixOS/nixpkgs/pull/384394).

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
GitHub: https://github.com/NixOS/nixpkgs/issues/385959
