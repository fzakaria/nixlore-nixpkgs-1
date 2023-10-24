From: "MathiasSven" <MathiasSven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Armagetronad Segmentation fault
Date: Tue, 24 Oct 2023 23:11:31 +0000
Message-ID: <263244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263244
X-GitHub-Login: MathiasSven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Armagetronad no longer runs, I don't remember the last time the game was properly working, but maybe one of its depedencies changed in `nixpkgs` resulting in this. Interestingly, the game still works if you use `valgrind` as in `valgrind armagetronad` in a shell `nix-shell -p valgrind`.

Doing `appimage-run ~/Downloads/ArmagetronAdvanced-0.2.9.1.1.AppImage` also works as exptected.

Is this reproducible?
```bash
~ ❯ armagetronad
Internal Error: Internal error in void tMemManager::Remove(memblock*) in tools/tMemManager.cpp:824 :
        Element is not in this heap!
Please send a Bug report!
Segmentation fault (core dumped)
```
Note: In most cases, I only get `Segmentation fault (core dumped)` printed to the console

### Notify maintainers

@numinit 

### Metadata

```console
~ ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.7, NixOS, 23.11 (Tapir), 23.11.20231019.7c9cc5a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixos"`
 - channels(mathiassven): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263244
