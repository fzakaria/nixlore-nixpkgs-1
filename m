From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3.pkgs.waitress-django/cudaPackages.saxpy/doc/test-runner: Use lib.fileset
Date: Mon, 01 Apr 2024 01:42:47 +0000
Message-ID: <300428.c2029013935@nixpkgs.nixlore.dev>
In-Reply-To: <300428@nixpkgs.nixlore.dev>
References: <300428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300428#issuecomment-2029013935
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see anything unusual going on, looks good to me.

`cudaPackages.saxpy` don't work on Jetson, and CUDA stuff don't work on Darwin.

---

## `aarch64-darwin`
```console
nixpkgs-review pr 300428 --checkout commit --no-shell
```
Result of `nixpkgs-review pr 300428` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  25 packages marked as broken and skipped:

- cudaPackages.saxpy
- cudaPackagesGoogle.saxpy
- cudaPackages_10.saxpy
- cudaPackages_11.saxpy
- tests.cuda.cudaPackages.saxpy
- tests.cuda.cudaPackagesGoogle.saxpy
- tests.cuda.cudaPackages_10.saxpy
- tests.cuda.cudaPackages_10_0.saxpy
- tests.cuda.cudaPackages_10_1.saxpy
- tests.cuda.cudaPackages_10_2.saxpy
- tests.cuda.cudaPackages_11.saxpy
- tests.cuda.cudaPackages_11_0.saxpy
- tests.cuda.cudaPackages_11_1.saxpy
- tests.cuda.cudaPackages_11_2.saxpy
- tests.cuda.cudaPackages_11_3.saxpy
- tests.cuda.cudaPackages_11_4.saxpy
- tests.cuda.cudaPackages_11_5.saxpy
- tests.cuda.cudaPackages_11_6.saxpy
- tests.cuda.cudaPackages_11_7.saxpy
- tests.cuda.cudaPackages_11_8.saxpy
- tests.cuda.cudaPackages_12.saxpy
- tests.cuda.cudaPackages_12_0.saxpy
- tests.cuda.cudaPackages_12_1.saxpy
- tests.cuda.cudaPackages_12_2.saxpy
- tests.cuda.cudaPackages_12_3.saxpy

  4 packages built:

- python311Packages.waitress-django
- python311Packages.waitress-django.dist
- python312Packages.waitress-django
- python312Packages.waitress-django.dist

## `aarch64-linux` with CUDA (non-Jetson)
```console
nixpkgs-review pr 300428 --checkout commit --no-shell --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "7.5" ]; }'
```
Result of `nixpkgs-review pr 300428 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "7.5" ]; }'` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- cudaPackages_10.saxpy
- tests.cuda.cudaPackages_10.saxpy
- tests.cuda.cudaPackages_10_0.saxpy
- tests.cuda.cudaPackages_10_1.saxpy
- tests.cuda.cudaPackages_10_2.saxpy
- tests.cuda.cudaPackages_11_0.saxpy
- tests.cuda.cudaPackages_11_1.saxpy
- tests.cuda.cudaPackages_11_2.saxpy
- tests.cuda.cudaPackages_11_3.saxpy

  1 package blacklisted:

- nixos-install-tools

  13 packages built:

- cudaPackages.saxpy (tests.cuda.cudaPackages.saxpy ,tests.cuda.cudaPackages_12.saxpy ,tests.cuda.cudaPackages_12_2.saxpy)
- cudaPackages_11.saxpy (cudaPackagesGoogle.saxpy ,tests.cuda.cudaPackagesGoogle.saxpy ,tests.cuda.cudaPackages_11.saxpy ,tests.cuda.cudaPackages_11_8.saxpy)
- python311Packages.waitress-django
- python311Packages.waitress-django.dist
- python312Packages.waitress-django
- python312Packages.waitress-django.dist
- tests.cuda.cudaPackages_11_4.saxpy
- tests.cuda.cudaPackages_11_5.saxpy
- tests.cuda.cudaPackages_11_6.saxpy
- tests.cuda.cudaPackages_11_7.saxpy
- tests.cuda.cudaPackages_12_0.saxpy
- tests.cuda.cudaPackages_12_1.saxpy
- tests.cuda.cudaPackages_12_3.saxpy

## `aarch64-linux` with CUDA (Jetson)
```console
nixpkgs-review pr 300428 --checkout commit --no-shell --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "7.2" ]; }'
```
Result of `nixpkgs-review pr 300428 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "7.2" ]; }'` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  25 packages marked as broken and skipped:

- cudaPackages.saxpy
- cudaPackagesGoogle.saxpy
- cudaPackages_10.saxpy
- cudaPackages_11.saxpy
- tests.cuda.cudaPackages.saxpy
- tests.cuda.cudaPackagesGoogle.saxpy
- tests.cuda.cudaPackages_10.saxpy
- tests.cuda.cudaPackages_10_0.saxpy
- tests.cuda.cudaPackages_10_1.saxpy
- tests.cuda.cudaPackages_10_2.saxpy
- tests.cuda.cudaPackages_11.saxpy
- tests.cuda.cudaPackages_11_0.saxpy
- tests.cuda.cudaPackages_11_1.saxpy
- tests.cuda.cudaPackages_11_2.saxpy
- tests.cuda.cudaPackages_11_3.saxpy
- tests.cuda.cudaPackages_11_4.saxpy
- tests.cuda.cudaPackages_11_5.saxpy
- tests.cuda.cudaPackages_11_6.saxpy
- tests.cuda.cudaPackages_11_7.saxpy
- tests.cuda.cudaPackages_11_8.saxpy
- tests.cuda.cudaPackages_12.saxpy
- tests.cuda.cudaPackages_12_0.saxpy
- tests.cuda.cudaPackages_12_1.saxpy
- tests.cuda.cudaPackages_12_2.saxpy
- tests.cuda.cudaPackages_12_3.saxpy

  1 package blacklisted:

- nixos-install-tools

  4 packages built:

- python311Packages.waitress-django
- python311Packages.waitress-django.dist
- python312Packages.waitress-django
- python312Packages.waitress-django.dist

## `aarch64-linux` without CUDA
```console
nixpkgs-review pr 300428 --checkout commit --no-shell
```
Result of `nixpkgs-review pr 300428` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- cudaPackages_10.saxpy
- tests.cuda.cudaPackages_10.saxpy
- tests.cuda.cudaPackages_10_0.saxpy
- tests.cuda.cudaPackages_10_1.saxpy
- tests.cuda.cudaPackages_10_2.saxpy
- tests.cuda.cudaPackages_11_0.saxpy
- tests.cuda.cudaPackages_11_1.saxpy
- tests.cuda.cudaPackages_11_2.saxpy
- tests.cuda.cudaPackages_11_3.saxpy

  1 package blacklisted:

- nixos-install-tools

  13 packages built:

- cudaPackages.saxpy (tests.cuda.cudaPackages.saxpy ,tests.cuda.cudaPackages_12.saxpy ,tests.cuda.cudaPackages_12_2.saxpy)
- cudaPackages_11.saxpy (cudaPackagesGoogle.saxpy ,tests.cuda.cudaPackagesGoogle.saxpy ,tests.cuda.cudaPackages_11.saxpy ,tests.cuda.cudaPackages_11_8.saxpy)
- python311Packages.waitress-django
- python311Packages.waitress-django.dist
- python312Packages.waitress-django
- python312Packages.waitress-django.dist
- tests.cuda.cudaPackages_11_4.saxpy
- tests.cuda.cudaPackages_11_5.saxpy
- tests.cuda.cudaPackages_11_6.saxpy
- tests.cuda.cudaPackages_11_7.saxpy
- tests.cuda.cudaPackages_12_0.saxpy
- tests.cuda.cudaPackages_12_1.saxpy
- tests.cuda.cudaPackages_12_3.saxpy

## `x86_64-darwin`
```console
nixpkgs-review pr 300428 --checkout commit --no-shell
```
Result of `nixpkgs-review pr 300428` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  25 packages marked as broken and skipped:

- cudaPackages.saxpy
- cudaPackagesGoogle.saxpy
- cudaPackages_10.saxpy
- cudaPackages_11.saxpy
- tests.cuda.cudaPackages.saxpy
- tests.cuda.cudaPackagesGoogle.saxpy
- tests.cuda.cudaPackages_10.saxpy
- tests.cuda.cudaPackages_10_0.saxpy
- tests.cuda.cudaPackages_10_1.saxpy
- tests.cuda.cudaPackages_10_2.saxpy
- tests.cuda.cudaPackages_11.saxpy
- tests.cuda.cudaPackages_11_0.saxpy
- tests.cuda.cudaPackages_11_1.saxpy
- tests.cuda.cudaPackages_11_2.saxpy
- tests.cuda.cudaPackages_11_3.saxpy
- tests.cuda.cudaPackages_11_4.saxpy
- tests.cuda.cudaPackages_11_5.saxpy
- tests.cuda.cudaPackages_11_6.saxpy
- tests.cuda.cudaPackages_11_7.saxpy
- tests.cuda.cudaPackages_11_8.saxpy
- tests.cuda.cudaPackages_12.saxpy
- tests.cuda.cudaPackages_12_0.saxpy
- tests.cuda.cudaPackages_12_1.saxpy
- tests.cuda.cudaPackages_12_2.saxpy
- tests.cuda.cudaPackages_12_3.saxpy

  4 packages built:

- python311Packages.waitress-django
- python311Packages.waitress-django.dist
- python312Packages.waitress-django
- python312Packages.waitress-django.dist

## `x86_64-linux` with CUDA
```console
nixpkgs-review pr 300428 --checkout commit --no-shell --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "7.5" ]; }'
```
Result of `nixpkgs-review pr 300428 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "7.5" ]; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  23 packages built:

- cudaPackages.saxpy (tests.cuda.cudaPackages.saxpy ,tests.cuda.cudaPackages_12.saxpy ,tests.cuda.cudaPackages_12_2.saxpy)
- cudaPackages_11.saxpy (cudaPackagesGoogle.saxpy ,tests.cuda.cudaPackagesGoogle.saxpy ,tests.cuda.cudaPackages_11.saxpy ,tests.cuda.cudaPackages_11_8.saxpy)
- cudaPackages_10.saxpy (tests.cuda.cudaPackages_10.saxpy ,tests.cuda.cudaPackages_10_2.saxpy)
- python311Packages.waitress-django
- python311Packages.waitress-django.dist
- python312Packages.waitress-django
- python312Packages.waitress-django.dist
- tests.cuda.cudaPackages_10_0.saxpy
- tests.cuda.cudaPackages_10_1.saxpy
- tests.cuda.cudaPackages_11_0.saxpy
- tests.cuda.cudaPackages_11_1.saxpy
- tests.cuda.cudaPackages_11_2.saxpy
- tests.cuda.cudaPackages_11_3.saxpy
- tests.cuda.cudaPackages_11_4.saxpy
- tests.cuda.cudaPackages_11_5.saxpy
- tests.cuda.cudaPackages_11_6.saxpy
- tests.cuda.cudaPackages_11_7.saxpy
- tests.cuda.cudaPackages_12_0.saxpy
- tests.cuda.cudaPackages_12_1.saxpy
- tests.cuda.cudaPackages_12_3.saxpy
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references

## `x86_64-linux` without CUDA
```console
nixpkgs-review pr 300428 --checkout commit --no-shell
```
Result of `nixpkgs-review pr 300428` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  23 packages built:

- cudaPackages.saxpy (tests.cuda.cudaPackages.saxpy ,tests.cuda.cudaPackages_12.saxpy ,tests.cuda.cudaPackages_12_2.saxpy)
- cudaPackages_11.saxpy (cudaPackagesGoogle.saxpy ,tests.cuda.cudaPackagesGoogle.saxpy ,tests.cuda.cudaPackages_11.saxpy ,tests.cuda.cudaPackages_11_8.saxpy)
- cudaPackages_10.saxpy (tests.cuda.cudaPackages_10.saxpy ,tests.cuda.cudaPackages_10_2.saxpy)
- python311Packages.waitress-django
- python311Packages.waitress-django.dist
- python312Packages.waitress-django
- python312Packages.waitress-django.dist
- tests.cuda.cudaPackages_10_0.saxpy
- tests.cuda.cudaPackages_10_1.saxpy
- tests.cuda.cudaPackages_11_0.saxpy
- tests.cuda.cudaPackages_11_1.saxpy
- tests.cuda.cudaPackages_11_2.saxpy
- tests.cuda.cudaPackages_11_3.saxpy
- tests.cuda.cudaPackages_11_4.saxpy
- tests.cuda.cudaPackages_11_5.saxpy
- tests.cuda.cudaPackages_11_6.saxpy
- tests.cuda.cudaPackages_11_7.saxpy
- tests.cuda.cudaPackages_12_0.saxpy
- tests.cuda.cudaPackages_12_1.saxpy
- tests.cuda.cudaPackages_12_3.saxpy
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
