From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?systemd:_`run0_--setenv=3DPATH`_doesn=E2=80=99t_actually_set_th?= =?utf-8?q?e_`PATH`_variable?=
Date: Fri, 27 Jun 2025 16:04:14 +0000
Message-ID: <420570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420570
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

[`run0` has a `--setenv` command-line option that can be used to set environment variables for the command that is being launched via `run0`.](https://www.freedesktop.org/software/systemd/man/latest/run0.html#--setenv=NAME[=VALUE]) For example, you could run `run0 --setenv=example_var=test_value -- hello` to run the `hello` command with the `example_var` environment variable set to `test_value`.

You should be able to use `--setenv=PATH=test_value` to set the `PATH` environment variable, but doing that doesn’t work on NixOS. Instead of being set to `test_value`, the `PATH` environment variable ends up getting set to `/run/wrappers/bin:/root/.nix-profile/bin:/nix/profile/bin:/root/.local/state/nix/profile/bin:/etc/profiles/per-user/root/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin`.

### Steps to reproduce

1. Create a file named `shell.nix` that contains this Nix expression:

    ```nix
    # This file is dedicated to the public domain using 🅭🄍1.0:
    # <https://creativecommons.org/publicdomain/zero/1.0>.
    let
      nixpkgsCommit = "30a61f056ac492e3b7cdcb69c1e6abdcf00e39cf";
      nixpkgsTarball = builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsCommit}.tar.gz";
        sha256 = "1l6kn2g9xf1rl179av9h3lc9szbnvf13l9arnmi9x81l9b1vw8gw";
      };
      pkgs = import nixpkgsTarball { };

      # NixOS
      run0NixOSTest = pkgs.testers.runNixOSTest {
        name =  "test-run0-setenv=PATH";
        # The security.pam.services.systemd-run0 thing is a work around for this
        # issue [1].
        #
        # [1]: <https://github.com/NixOS/nixpkgs/issues/361592>
        nodes.machine.security.pam.services.systemd-run0 = { };
        testScript = ''
          start_all()
          machine.succeed(
            "run0"
            + " --setenv=PATH=test_value"
            + " --setenv=other_var=test_value"
            + " --"
            + " printenv PATH other_var"
            + " > output.txt"
          )
          machine.copy_from_vm("output.txt", ".")
        '';
      };

      # Arch Linux
      inherit (pkgs.lib.strings) escapeShellArg;
      # I chose this Arch Linux image because it comes with systemd 257.6. The
      # version of Nixpkgs that this expression uses also ships systemd 257.6.
      archLinuxVMImage = pkgs.fetchurl {
        url = "https://gitlab.archlinux.org/archlinux/arch-boxes/-/package_files/9616/download";
        hash = "sha256-K1jWCzdDfRpBH7AtwgZue1yHH3an7fn+Ue7BslkhqYY=";
      };
      shellName = "shell-for-testing-run0-bug";
    in pkgs.mkShellNoCC {
      name = shellName;
      packages = with pkgs; [
        coreutils
        qemu
      ];
      shellHook = ''
        set -o errexit -o nounset -o pipefail
        readonly temporary_directory="$(mktemp --directory --suffix=-${escapeShellArg shellName})"
        trap 'cd /; rm --recursive --force "$temporary_directory"' EXIT
        cd "$temporary_directory"
        cp --no-preserve=mode ${escapeShellArg archLinuxVMImage} hda.qcow2

        echo On NixOS, this command…
        echo
        echo $'\trun0 --setenv=PATH=test_value --setenv=other_var=test_value -- printenv PATH other_var'
        echo
        echo …prints this:
        echo
        cat -- ${escapeShellArg "${run0NixOSTest}/output.txt"}
        echo
        echo \
          This script will now start an Arch Linux virtual machine. After the \
          virtual machine boots, please do the following to verify that this is a \
          NixOS-specific bug:
        echo
        echo 1. Wait for the VM to boot.
        echo 2. Log in \(username: “arch”, password: “arch”\).
        echo 3. Run this command:
        echo
        echo $'\tsudo -- run0 --setenv=PATH=test_value --setenv=other_var=test_value -- printenv PATH other_var'
        echo
        echo $'\t(“sudo” is needed here because the Arch VM doesn’t come with polkit installed).'
        echo
        echo 4. Verify that that command prints this:
        echo
        echo test_value
        echo test_value
        echo
        echo 5. Once you’re done with the virtual machine, shut it down by running this command:
        echo
        echo $'\tsudo -- systemctl poweroff'
        echo
        read -rsp 'Press ENTER to continue…'
        echo
        qemu-system-x86_64 \
          -m 1024 \
          -hda hda.qcow2
        exit
      '';
    }
    ```
1. Run the script inside that Nix expression by running the following command:

    ```bash
    nix-shell <path to shell.nix>
    ```
1. Eventually, that command will print instructions to your terminal. Follow those instructions.

### Expected behaviour

The command should have printed `test_value\ntest_value` on both NixOS and Arch Linux.

### Screenshots

_No response_

### Relevant log output
```console
$ # On NixOS…
$ nix-shell shell.nix 
On NixOS, this command…

        run0 --setenv=PATH=test_value --setenv=other_var=test_value -- printenv PATH other_var

…prints this:

/run/wrappers/bin:/root/.nix-profile/bin:/nix/profile/bin:/root/.local/state/nix/profile/bin:/etc/profiles/per-user/root/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin
test_value

This script will now start an Arch Linux virtual machine. After the virtual machine boots, please do the following to verify that this is a NixOS-specific bug:

1. Wait for the VM to boot.
2. Log in (username: “arch”, password: “arch”).
3. Run this command:

        sudo -- run0 --setenv=PATH=test_value --setenv=other_var=test_value -- printenv PATH other_var

        (“sudo” is needed here because the Arch VM doesn’t come with polkit installed).

4. Verify that that command prints this:

test_value
test_value

5. Once you’re done with the virtual machine, shut it down by running this command:

        sudo -- systemctl poweroff

Press ENTER to continue…

[arch@archlinux ~]$ # Inside the Arch Linux VM...
[arch@archlinux ~]$ sudo -- run0 --setenv=PATH=test_value --setenv=other_var=test_value -- printenv PATH other_var
test_value
test_value
[arch@archlinux ~]$ sudo -- systemctl poweroff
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

- @flokli
- @arianvp
- @ElvishJerricco
- @aanderse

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
GitHub: https://github.com/NixOS/nixpkgs/issues/420570
