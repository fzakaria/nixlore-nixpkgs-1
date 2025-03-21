From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: androidsdk arm64-v8a-29_r13 due to incorrect hash
Date: Fri, 21 Mar 2025 02:01:04 +0000
Message-ID: <391715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391715
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Steps to reproduce

ChatGPT created a nix-shell for me with flutter build for android.

shell.nix
```
{ pkgs ? import <nixpkgs> {} }:

pkgs.buildFHSUserEnv {
  name = "flutter-fhs-env";

  targetPkgs = p: [
    p.flutter
    p.androidsdk
  ];

  runScript = ''
    export ANDROID_HOME=${pkgs.androidsdk}/libexec/android-sdk
    export PATH="$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools:$ANDROID_HOME/emulator:$PATH"
    echo "Entering FHS environment. You can now run: flutter doctor && flutter build apk"
    bash
  '';
}
```
Then i try to build it, but it fails:

nix-shell

The issue is not that my disk is full. I now have 30 GB free.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
trying https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-31_r09-linux.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 1116M  100 1116M    0     0  2865k      0  0:06:38  0:06:38 --:--:-- 3279k
error: hash mismatch in fixed-output derivation '/nix/store/c3qhmklizx261p0krivpq7kkdgz203hd-arm64-v8a-29_r13.zip.drv':
         specified: sha1-XvSIjOR6JKnpbkVBj5/SbxyODxM=
            got:    sha1-+Wse5nfxvS3c/wuTSF6cZdsuYWA=
error: 1 dependencies of derivation '/nix/store/75xkijc1bn1aj6ha1qp599zlaayf51ja-android-sdk-system-image-29-google_apis-arm64-v8a-system-image-29-google_apis-x86-system-image-29-google_apis-x86_64-29-google_apis-arm64-v8a-29-google_apis-x86-29-google_apis-x86_64.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jcmxw7chdgvpa2vb3kcl4gprapgpn5n5-androidsdk.drv' failed to build
error: 1 dependencies of derivation '/nix/store/md7lcyjwn6k2sbp2pvyy4i2d9nfv78an-flutter-fhs-env-fhsenv-rootfs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6izg5ih4ixd4y0qjqlhzw5hpz7z5m0qj-flutter-fhs-env-bwrap.drv' failed to build
```
### Additional context

Hydra breaks when searching.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.5, NixOS, 24.11 (Vicuna), 24.11.715216.1546c45c5386`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/391715
