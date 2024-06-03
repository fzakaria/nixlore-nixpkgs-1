From: "luksfarris" <luksfarris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package ulauncher missing python dependency
Date: Mon, 03 Jun 2024 12:37:13 +0000
Message-ID: <316898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316898
X-GitHub-Login: luksfarris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When using the package `ulauncher`, some extensions (like https://github.com/zakuciael/ulauncher-jetbrains-reloaded) require the python package `semver`. When running without it, I get the error `ModuleNotFoundError: No module named 'semver'`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add package `ulauncher`
2. Run with `ulauncher -v --dev`
3. Install plugin https://github.com/zakuciael/ulauncher-jetbrains-reloaded
4. Exit and run again with `ulauncher -v --dev`
5. Extension crashes and log report errors

### Expected behavior

The extension doesn't crash

### Screenshots
```console
Traceback (most recent call last):
  File "/home/farris/.local/share/ulauncher/extensions/com.github.zakuciael.ulauncher-jetbrains-reloaded/main.py", line 8, in <module>
    import semver
ModuleNotFoundError: No module named 'semver'
2024-06-03 14:31:12,961 | ERROR | ulauncher.api.server.ExtensionRunner: _run_process() | Extension "com.github.zakuciael.ulauncher-jetbrains-reloaded" was terminated with code 1
```
### Notify maintainers

@aaronjanse @SebTM

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
these 6 paths will be fetched (0.75 MiB download, 10.20 MiB unpacked):
  /nix/store/xx7x1dwybpssfhq8yikvzz38bh3yrq97-file-5.45
  /nix/store/4i0j14zymvlngyyhq2254f4g9m9my98y-gnu-config-2024-01-01
  /nix/store/cdzpn0rdq810aknww3w9fy3wmw9ixr66-gnumake-4.4.1
  /nix/store/nbad47q0m0m9c5xid7zh05hiknwircbp-patchelf-0.15.0
  /nix/store/xfhkjnpqjwlf6hlk1ysmq3aaq80f3bjj-stdenv-linux
  /nix/store/bq6xbl9cq6hkcn65mz2fzc2k38xiv87h-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/4i0j14zymvlngyyhq2254f4g9m9my98y-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
copying path '/nix/store/xx7x1dwybpssfhq8yikvzz38bh3yrq97-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/cdzpn0rdq810aknww3w9fy3wmw9ixr66-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/nbad47q0m0m9c5xid7zh05hiknwircbp-patchelf-0.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/bq6xbl9cq6hkcn65mz2fzc2k38xiv87h-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/xfhkjnpqjwlf6hlk1ysmq3aaq80f3bjj-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.11 (Vicuña), 24.11.20240527.9ca3f64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/b2xy0gk6sd3fc8zamarfzach5f3wpkvi-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/316898
