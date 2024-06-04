From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: armeabi-v7a-24_r07 due to incorrect hash
Date: Tue, 04 Jun 2024 02:24:59 +0000
Message-ID: <317057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317057
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build

### Build log
```nix
these 6 derivations will be built:
  /nix/store/4wfjw9ysza5wkq7ycn6znw5h8h6sp1gf-armeabi-v7a-24_r07.zip.drv
  /nix/store/2w2khvf0nw6w2zqy7mmqpj5z9gpm8i45-android-sdk-system-image-24-default-armeabi-v7a-24-default-armeabi-v7a.drv
  /nix/store/di9k0xggl5cl7vvb12zdkwpz31xbgis6-android-sdk-emulator-35.1.4.drv
  /nix/store/ysmvdk08ss230r9750wf2j03jr0ilvbi-androidsdk-tools.drv
  /nix/store/d6v3mrlahrsl5irzrbg7vam939hglb80-android-sdk-build-tools-34.0.0.drv
  /nix/store/mvm984kcc55sf2qsz97nkxs60sqg1kh7-androidsdk.drv
building '/nix/store/4wfjw9ysza5wkq7ycn6znw5h8h6sp1gf-armeabi-v7a-24_r07.zip.drv'...

trying https://dl.google.com/android/repository/sys-img/android/armeabi-v7a-24_r07.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  270M  100  270M    0     0  7819k      0  0:00:35  0:00:35 --:--:-- 8455k
error: hash mismatch in fixed-output derivation '/nix/store/4wfjw9ysza5wkq7ycn6znw5h8h6sp1gf-armeabi-v7a-24_r07.zip.drv':
         specified: sha1-4ixHr9BjmLNfJwXKLn+oUyM1FWg=
            got:    sha1-NFRUa07tLWw90G1HdX1tqfQXYDM=
error: 1 dependencies of derivation '/nix/store/2w2khvf0nw6w2zqy7mmqpj5z9gpm8i45-android-sdk-system-image-24-default-armeabi-v7a-24-default-armeabi-v7a.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mvm984kcc55sf2qsz97nkxs60sqg1kh7-androidsdk.drv' failed to build
```
### Additional context

Related to Android app emulation

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05.675.805a384895c6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"agenix, home-manager-24.05.tar.gz, nixos-24.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317057
