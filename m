From: "ada4a" <ada4a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bitwarden-desktop
Date: Fri, 18 Oct 2024 09:24:33 +0000
Message-ID: <349491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349491
X-GitHub-Login: ada4a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build bitwarden-desktop

### Build log
The failure seems to happen during `checkPhase`:
``` log
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
~/source/apps/desktop/desktop_native ~/source
Executing cargoCheckHook
environment: line 7: prependToVar: command not found
```
Full log: https://gist.github.com/ugur-a/d742c480029d52144ef4df754102e1dd

### Additional context
I've tried digging a little.
1. `cargoCheckHook` is defined at https://github.com/NixOS/nixpkgs/blob/a3c0b3b21515f74fd2665903d4ce6bc4dc81c77c/pkgs/build-support/rust/hooks/cargo-check-hook.sh
2. `prependToVar` is first used on line 15: https://github.com/NixOS/nixpkgs/blob/a3c0b3b21515f74fd2665903d4ce6bc4dc81c77c/pkgs/build-support/rust/hooks/cargo-check-hook.sh#L15
3. ... and defined at https://github.com/NixOS/nixpkgs/blob/a3c0b3b21515f74fd2665903d4ce6bc4dc81c77c/pkgs/stdenv/generic/setup.sh#L322

So theoretically, `prependToVar` should be found, but for some reason it isn't.

I couldn't find any recent commits touching any of these.


### Notify maintainers
@amarshall (though I'm unsure whether Bitwarden actually has anything to do with this)
@dotlambda (because of #343097)

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.53, NixOS, 24.11 (Vicuna), 24.11.20241001.27e30d1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/lryfc8mhk1czqsa421di2y5nzz5c3b8m-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349491
