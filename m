From: "zyhe16" <zyhe16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: miru (version 5.1.3)
Date: Thu, 20 Jun 2024 21:42:39 +0000
Message-ID: <321347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321347
X-GitHub-Login: zyhe16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. ```nh os switch --update```
### Build log
```bash
error: builder for '/nix/store/q72cy90bj2l433vmvry1f3qaij9h0h3q-miru-5.1.3.AppImage.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://github.com/ThaUnknown/miru/releases/download/v5.1.3/linux-Miru-5.1.3.AppImage
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download miru-5.1.3.AppImage from any mirror
       For full logs, run 'nix log /nix/store/q72cy90bj2l433vmvry1f3qaij9h0h3q-miru-5.1.3.AppImage.drv'.
error: 1 dependencies of derivation '/nix/store/7b16qph6mpp4z83xkmj70hc3mrq8pbmm-miru-5.1.3-extracted.drv' failed to build
copying path '/nix/store/g0kz1glp8yhrflfsjanhj1805x67qsyk-ffmpeg-full-6.1.1-lib' from 'https://cache.nixos.org'
error: 1 dependencies of derivation '/nix/store/70gn3ll8qym9wzhs48rxqisc94ivpj4r-miru-5.1.3.drv' failed to build
copying path '/nix/store/hdhz1am7jpgkh3sq7sfqwz041pf01mnd-gcc-13.3.0' from 'https://cache.nixos.org'
copying path '/nix/store/4w9yg47iwffi4ngq8l7a9y0c56ahc8yk-containers.conf' from 'https://cache.nixos.org'
copying path '/nix/store/0cc867h8iiw0jhfsnbi775rpjqmkv0jn-pyright-internal-1.1.367' from 'https://cache.nixos.org'
copying path '/nix/store/ls65w02d9yds1gv62k54fbavwkin6j6c-qt6gtk2-0.2-unstable-2024-05-06' from 'https://cache.nixos.org'
copying path '/nix/store/488pild8br6aaaqv1069qgcw4l62ib3g-runc-1.1.13' from 'https://cache.nixos.org'
error: 1 dependencies of derivation '/nix/store/yndwxcygkhiqqk684k5za0d7j2v6959l-system-path.drv' failed to build
copying path '/nix/store/jd6nn6nyy3y4v1sngkp815vm1rmzwkys-rust-analyzer-unwrapped-2024-06-11' from 'https://cache.nixos.org'
error: 1 dependencies of derivation '/nix/store/rnarg5kw7pxb91fb2dp31bgcy7bmaf3g-nixos-system-nixos-24.11.20240618.c00d587.drv' failed to build
┏━ 1 Errors: 
 ⋮ 
┃        >
┃        > trying https://github.com/ThaUnknown/miru/releases/download/v5.1.3/linux-Miru-5.1.3.AppImage
┃        >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
┃        >                                  Dload  Upload   Total   Spent    Left  Speed
┃        >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
┃        > curl: (22) The requested URL returned error: 404
┃        > error: cannot download miru-5.1.3.AppImage from any mirror
┃        For full logs, run 'nix log /nix/store/q72cy90bj2l433vmvry1f3qaij9h0h3q-miru-5.1.3.AppImage.drv'.
┣━ Dependency Graph:
┃    │  ┌─ ⏵ discord-0.0.56.tar.gz ⏱ 30s
┃    ├─ ⏸ discord-0.0.56
┃    │     ┌─ ⚠ miru-5.1.3.AppImage failed with exit code 1 after ⏱ 0s
┃    │  ┌─ ⏸ miru-5.1.3-extracted
┃    ├─ ⏸ miru-5.1.3
┃    ├─ ⏵ python3.11-auto-cpufreq-2.3.0 (buildPhase) ⏱ 31s
┃ ┌─ ⏸ system-path
┃ ⏸ nixos-system-nixos-24.11.20240618.c00d587
┣━━━ Builds             │ Downloads         │ Host                                                   
┃    ⏵ 4 │ ✔ 17 │       │     │      │      │ localhost                                              
┃        │      │       │     │ ↓ 44 │      │ [1]: https://cache.nixos.org                           
┃        │      │       │     │ ↓  3 │      │ [2]: https://hyprland.cachix.org                       
┗━ ∑ ⏵ 4 │ ✔ 17 │ ⏸ 111 │ ↓ 0 │ ↓ 47 │ ⏸ 51 │ ⚠ Exited after 1 build failures at 00:35:16 after 1m38s
Error: 
   0: Command exited with status Exited(1)

Location:
   src/commands.rs:151
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.3-zen1, NixOS, 24.11 (Vicuna), 24.11.20240613.e9ee548`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos, nixpkgs, unstable"`
 - nixpkgs: `/home/ate329/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321347
