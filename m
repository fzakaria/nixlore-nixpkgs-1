From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow configuring NPM without installing any NPM package
Date: Wed, 01 Nov 2023 01:24:26 +0000
Message-ID: <264708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264708
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I use NPM for various projects at work, and they use different versions. So I explicitly *don't* want to install any version of NPM globally to avoid accidentally using the wrong version. Currently, setting `programs.npm.npmrc` itself doesn't create a global NPM RC file, I also have to set `programs.npm.enable = true;`, resulting in installing the NPM package.

### Steps to reproduce

1. Set `programs.npm.npmrc` to a non-default value
2. Rebuild
3. Verify that no global NPM RC file is created
4. Also set `programs.npm.enable = true;`
5. Rebuild
6. Verify that the unwanted NPM package is installed

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.60, NixOS, 23.05 (Stoat), 23.05.4603.3e10c80821de`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05, nixos-unstable"`
 - channels(username): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264708
