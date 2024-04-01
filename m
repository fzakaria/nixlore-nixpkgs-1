From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bibata-cursors: add option to select single cursors
Date: Mon, 01 Apr 2024 16:08:07 +0000
Message-ID: <300730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300730
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Thank you for updating `bibata-cursors` in #261532. Is it possible to add the option of only selecting certain cursors to be installed like e.g. with `nerdfonts` (the cursors are quite sizeable)?

Right now i am using an overlay but i guess this isn't the best way to do it and is at risk of breaking with every update:
```
      (final: prev: {
        bibata-cursors =
          prev.bibata-cursors.overrideAttrs
          {
            buildPhase = ''
              runHook preBuild
              ctgen build.toml -p x11 -d $bitmaps/Bibata-Modern-Amber -n 'Bibata-Modern-Amber' -c 'Yellowish and rounded edge bibata cursors.'
              runHook postBuild
            '';
          };
      })
```
### Notify maintainers
@eclairevoyant @AdsonCicilioti

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.2, NixOS, 24.05 (Uakari), 24.05pre604424.d8fe5e6c92d0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300730
