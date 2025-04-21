From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: immich: Wrong flag used for admin-cli (Unknown command: "cli")
Date: Mon, 21 Apr 2025 11:00:37 +0000
Message-ID: <400512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400512
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

At some point, the command for admin-cli changed from `cli` to `immich-admin`, but the nixpkgs package was not updated.

### Steps to reproduce

```shellsession
nix shell nixpkgs#immich
admin-cli
```
```
Unknown command: "cli"
```

### Expected behaviour

I expected to get the help menu for `immich-admin`, and to use those subcommands

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

seeing as `/nix/store/wdmqdh4i1hffis60s7q0h7lafbz7pnzk-immich-1.131.3/bin/admin-cli` is just
```
exec "/nix/store/5z0wi8qwah6y9cv3na0fgjzbk9ihh1pz-nodejs-22.14.0/bin/node"  /nix/store/wdmqdh4i1hffis60s7q0h7lafbz7pnzk-immich-1.131.3/dist/main cli "$@" 
```
I've tried to manually invoke
```
/nix/store/5z0wi8qwah6y9cv3na0fgjzbk9ihh1pz-nodejs-22.14.0/bin/node /nix/store/wdmqdh4i1hffis60s7q0h7lafbz7pnzk-immich-1.131.3/dist/main immich-admin
```
and it works (given your current dir is `/nix/store/wdmqdh4i1hffis60s7q0h7lafbz7pnzk-immich-1.131.3`)
```
Usage: main [options] [command]

Options:
  -h, --help              display help for command

Commands:
  reset-admin-password    Reset the admin password
  enable-password-login   Enable password login
  disable-password-login  Disable password login
  enable-oauth-login      Enable OAuth login
  disable-oauth-login     Disable OAuth login
  list-users              List Immich users
  version                 Print Immich version
  help [command]          display help for command
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.11, NixOS, 25.05 (Warbler), 25.05.20250417.b024ced`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.92.0
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /root/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/root/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/root/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/root/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/hzjh98wy02im2dlqvc98l5d88rmp5j6v-lix-2.92.0/share`
 - nixpkgs: `/nix/store/isfbldda5j8j6x3nbv1zim0c0dpf90v8-source`

### Notify maintainers

@dotlambda 
@jvanbruegge
@Scrumplex
@titaniumtown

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
GitHub: https://github.com/NixOS/nixpkgs/issues/400512
