From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud eager migrations break system rollback
Date: Thu, 08 Aug 2024 19:48:40 +0000
Message-ID: <333284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333284
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

when using a system like deploy-rs (which auto-rollbacks on certain deployment failures)
nextcloud will break if a nextcloud upgrade coincides and/or is part of a deployment  failure

### Expected behavior

as migrations alter state and prevent rollback, i consider it critical to have a choice when to do them
i had numerous nixos updates noe where something unrelated to nextcloud failed a update, and in turn broke my system locking me on a old generation that no longer has a working nextcloud version

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.63, NixOS, 24.11 (Vicuna), 24.11.20240701.00d80d1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-22.11pre405311.97747d3209e"`
 - nixpkgs: `/nix/store/j4jzjbr302cw5bl0n3pch5j9bh5qwmaj-source`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333284
