From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: androidenv.composeAndroidPackages produces broken emulator on aarch64-darwin
Date: Thu, 28 Nov 2024 18:33:29 +0000
Message-ID: <359918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359918
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

androidenv.composeAndroidPackages produces broken emulator on aarch64-darwin since the architecture of produced binary is x86_64 instead of arm64

the binary can be ran via rosetta, but it fails at runtime when trying to actually start an emulated device:
```
Avd's CPU Architecture 'arm64' is not supported by the QEMU2 emulator on x86_64 host.
```
## Steps To Reproduce

Steps to reproduce the behavior:

run the following on MacOS with arm processor:

1. clone https://github.com/rhinofi/android-nixpkgs-test/tree/d798a26af319157bbfa4bf6eaf8e3c1313021c60
2. run `nix build .#androidenv-emulator`
3. run `file -b result/libexec/android-sdk/emulator/emulator`

you will see:
```
Mach-O 64-bit x86_64 executable, flags:<NOUNDEFS|DYLDLINK|TWOLEVEL|WEAK_DEFINES|BINDS_TO_WEAK|PIE>
```
## Expected behavior

it should produce an arm64 binary, like https://github.com/tadfisher/android-nixpkgs does
example included in the above repo:
```sh
nix build
file -b $(realpath result/share/android-sdk/emulator/emulator)
```
which outputs:
```
Mach-O 64-bit arm64 executable, flags:<NOUNDEFS|DYLDLINK|TWOLEVEL|WEAK_DEFINES|BINDS_TO_WEAK|PIE>
```
## Screenshots

## Additional context

## Metadata

## Notify maintainers

@numinit @hadilq

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359918
