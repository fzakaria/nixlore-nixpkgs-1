From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: jellyseerr
Date: Sat, 08 Feb 2025 23:09:01 +0000
Message-ID: <380486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380486
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Build jellyseerr from latest nixpkgs unstable

Jellyseerr fails build with `ERROR: noBrokenSymlinks: found 394 dangling symlinks and 0 reflexive symlinks`.

Seems to be due to #370750

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/288005476

### Relevant log output

```console
ERROR: noBrokenSymlinks: the symlink /nix/store/w1999576f7a06rhs0xsxz7i5fy6bwany-jellyseerr-2.3.0/share/node_modules/@eslint/js points to a missing target /nix/store/w1999576f7a06rhs0xsxz7i5fy6bwany-jellyseerr-2.3.0/share/node_modules/.pnpm/@eslint+js@8.35.0/node_modules/@eslint/js
ERROR: noBrokenSymlinks: the symlink /nix/store/w1999576f7a06rhs0xsxz7i5fy6bwany-jellyseerr-2.3.0/share/node_modules/@eslint/eslintrc points to a missing target /nix/store/w1999576f7a06rhs0xsxz7i5fy6bwany-jellyseerr-2.3.0/share/node_modules/.pnpm/@eslint+eslintrc@2.1.4/node_modules/@eslint/eslintrc
ERROR: noBrokenSymlinks: the symlink /nix/store/w1999576f7a06rhs0xsxz7i5fy6bwany-jellyseerr-2.3.0/share/node_modules/eslint-visitor-keys points to a missing target /nix/store/w1999576f7a06rhs0xsxz7i5fy6bwany-jellyseerr-2.3.0/share/node_modules/.pnpm/eslint-visitor-keys@3.4.3/node_modules/eslint-visitor-keys
ERROR: noBrokenSymlinks: the symlink /nix/store/w1999576f7a06rhs0xsxz7i5fy6bwany-jellyseerr-2.3.0/share/node_modules/eslint-import-resolver-node points to a missing target /nix/store/w1999576f7a06rhs0xsxz7i5fy6bwany-jellyseerr-2.3.0/share/node_modules/.pnpm/eslint-import-resolver-node@0.3.9/node_modules/eslint-import-resolver-node
ERROR: noBrokenSymlinks: the symlink /nix/store/w1999576f7a06rhs0xsxz7i5fy6bwany-jellyseerr-2.3.0/share/node_modules/eslint-plugin-import points to a missing target /nix/store/w1999576f7a06rhs0xsxz7i5fy6bwany-jellyseerr-2.3.0/share/node_modules/.pnpm/eslint-plugin-import@2.29.1_@typescript-eslint+parser@5.54.0_eslint@8.35.0_typescript@4.9.5__eslint@8.35.0/node_modules/eslint-plugin-import
ERROR: noBrokenSymlinks: the symlink /nix/store/w1999576f7a06rhs0xsxz7i5fy6bwany-jellyseerr-2.3.0/share/node_modules/prettier-linter-helpers points to a missing target /nix/store/w1999576f7a06rhs0xsxz7i5fy6bwany-jellyseerr-2.3.0/share/node_modules/.pnpm/prettier-linter-helpers@1.0.0/node_modules/prettier-linter-helpers
ERROR: noBrokenSymlinks: the symlink /nix/store/w1999576f7a06rhs0xsxz7i5fy6bwany-jellyseerr-2.3.0/share/node_modules/eslint-utils points to a missing target /nix/store/w1999576f7a06rhs0xsxz7i5fy6bwany-jellyseerr-2.3.0/share/node_modules/.pnpm/eslint-utils@3.0.0_eslint@8.35.0/node_modules/eslint-utils
ERROR: noBrokenSymlinks: the symlink /nix/store/w1999576f7a06rhs0xsxz7i5fy6bwany-jellyseerr-2.3.0/share/node_modules/@types/eslint points to a missing target /nix/store/w1999576f7a06rhs0xsxz7i5fy6bwany-jellyseerr-2.3.0/share/node_modules/.pnpm/@types+eslint@8.56.10/node_modules/@types/eslint
ERROR: noBrokenSymlinks: the symlink /nix/store/w1999576f7a06rhs0xsxz7i5fy6bwany-jellyseerr-2.3.0/share/node_modules/eslint-import-resolver-typescript points to a missing target /nix/store/w1999576f7a06rhs0xsxz7i5fy6bwany-jellyseerr-2.3.0/share/node_modules/.pnpm/eslint-import-resolver-typescript@3.6.1_@typescript-eslint+parser@7.2.0_eslint@8.35.0_typescr_4g4qkpqpomgxb52lxcnwyrj3me/node_modules/eslint-import-resolver-typescript
ERROR: noBrokenSymlinks: found 394 dangling symlinks and 0 reflexive symlinks
```

### Additional context

Log is a short tail. Full log references 394 dangling symlinks

#370750 provides `dontCheckForBrokenSymlinks` to disable the new hook. This could be used as a stopgap measure

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.1, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos

### Notify maintainers

@camillemndn

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380486
