From: "mboyea" <mboyea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `writeShellApplication` does not quote `runtimeEnv` strings, triggering SC2209
Date: Sun, 22 Dec 2024 04:43:43 +0000
Message-ID: <367288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367288
X-GitHub-Login: mboyea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

In `pkgs.writeShellApplication`, when the `runtimeEnv` attrset includes a string attribute that could be interpreted as a command, it fails to build because of `SC2209`.
```nix
{ pkgs ? import <nixpkgs> {} }: pkgs.writeShellApplication {
  name = "test";
  runtimeEnv = {
    TEST_VAR = "ls";
  };
  text = ''echo "$TEST_VAR"'';
}
```
```sh
SC2209 (warning): Use var=$(command) to assign output (or quote to assign string).
```
## Steps To Reproduce

1. Copy the following into a terminal with Nix installed.
  ```sh
  nix-build - << EOF
  { pkgs ? import <nixpkgs> {} }: pkgs.writeShellApplication {
    name = "test";
    runtimeEnv = {
      TEST_VAR = "ls";
    };
    text = ''echo "$TEST_VAR"'';
  }
  EOF
  ```
2. Press enter to run the command.
3. Observe `SC2209`.

## Expected behavior

The above script should successfully build. When run, the script would print "ls" to the console.

## Screenshots

N/A

## Additional context

`pkgs.writeShellApplication` uses `lib.toShellVar` to generate the variable in the shell script.

- See `pkgs.writeShellApplication` at [pkgs/build-support/trivial-builders/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/trivial-builders/default.nix#L286).
- See `lib.toShellVar` at [lib/strings.nix](https://github.com/NixOS/nixpkgs/blob/master/lib/strings.nix#L1198).
- See `SC2209` at [shellcheck.net/wiki/SC2209](https://www.shellcheck.net/wiki/SC2209).

For sure, the solution is to modify the generated shell script such that:

`TEST_VAR=ls` -> `TEST_VAR="ls"`

This change must occur within either `pkgs.writeShellApplication` or `lib.toShellVar`.

I believe it would be best for the solution to be within the `lib.toShellVar` definition.
Perhaps the solution is as easy as adding quotes around the variable.
I believe Nix requires the input of toShellVar to be a string anyways.
If not, additional edge cases must be considered for each datatype that could be passed.

## Metadata
```txt
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.66, NixOS, 24.11 (Vicuna), 24.11.20241216.3945713`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/wj2qla569hnxwqfc26imv5hqbxc1rc27-source`
```
## Notify maintainers

- `lib.toShellVar` @ncfavier @roberth
- `pkgs.writeShellApplication` @lovesegfault @9999years

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367288
