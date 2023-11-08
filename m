From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS `apply` script [refactor + feature]
Date: Wed, 08 Nov 2023 16:06:08 +0000
Message-ID: <266290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266290
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

_Add an "apply" script to NixOS._

Audience:
 - deployment tool developers
 - power users (e.g. `nix run .#.nixosConfigurations.foo.config.system.build.apply`).

Benefits:

- Reduce the number of `--target-host` ssh roundtrips and `sudo` invocations (ie solve https://github.com/NixOS/nixpkgs/issues/258974)
- Provide a good interface for deployment tools that handle evaluation and build for their user.
  - `nixos-rebuild` is not suitable as a backend for most such tools because it can't take a toplevel path. Most `nixos-rebuild` functionality is redundant.
  - `switch-to-configuration` does not manage the profile. Changing this script breaks too much.
    That said, we have some currently incorrect documentation claiming that `switch-to-configuration switch` is equivalanet to `nixos-rebuild switch`.

Functionality:

Manage the profile link and initiate actions that need to run on the target host.

**Responsibilities of NixOS scripts**

- `nixos-rebuild`: UI, build and remote deployment. Specifically:
  - building a new Nix that matches the configuration
  - evaluation and realisation of the configuration
  - ssh to the target machine (if --target-host is specified)
- `apply`: Exactly the things that need to be done on the target host
  - set the profile to new path
    - or perform profile rollback, noting the "new" path
  - run the action safely and reproducibly in `systemd-run` if available
  - initiating the switch
  - initiating the installation of the bootloader
- `switch-to-configuration`:
   - the grunt work of actually switch and installing the bootloader

**Callers of the apply script**

The new apply script will be called and packaged in multiple ways:

- The `nixos-rebuild` package: For applying configurations that pre-date the toplevel/bin/apply script
- `toplevel/bin/apply`: The normal script for applying configurations. The script is copied into toplevel because it needs to hardcode the toplevel path. Deployment tools may call this directly.
- `system.build.apply`: Same script but not incorporated into toplevel in order to GC the activation stuff after activation has run (it's a tradeoff). Very optional to even use this.

**Interface**

- Similar to `switch-to-configuration`.
- Extra: a parameter that allows `pathToConfig` to be specified, which is useful when reusing the script implementation for deploying legacy (non-`apply`) configurations.
- Extra: default action. `switch`? This makes the command nicer to use when called directly by a user. Maybe the default action should be switch + timeout + rollback? At least for configurations that have such functionality. That's TBD, so perhaps the default should be postponed until that's done.

Out of scope: if we'll have a `nixos` command, it could have an `apply` subcommand that has `nixos-rebuild`-like functionality evaluates and builds before deferring to an `apply` script that has a very similar interface. For me this is reason to think about `apply` as a somewhat nice interface for users, because then it will be feasible to have an analogous interface in the `nixos apply` command.

**TODO**

- [ ] Make `nixos-rebuild` not write a result symlink. It performs a non-permanent deployment - not to be confused with `build-vm`, which is for testing "in isolation" (somewhat).
- [x] Write a test for `--target-host`. See `nixops_unstable` test for example of this kind of thing. Add it to `nixos-rebuild.tests`.
- [ ] Implement the apply script outside of `toplevel` and make `nixos-rebuild` use it in order to perform the steps after build. This includes reading the profile when it's a rollback instead of a new toplevel, as well as setting the new profile regardless of rollback vs new.
  - [ ] Clean up the control flow in a prep PR first?
- [ ] Add `apply` to `toplevel/bin`. Make `nixos-rebuild` call it when it knows that the script exists (ie not a rollback), or come up with an `sh` script that defers this compatibility logic to the remote?
- [ ] Update the manual. Most occurrences of `switch-to-configuration` should probably be changed to `apply`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266290
