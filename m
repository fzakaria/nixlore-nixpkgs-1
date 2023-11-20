From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python311Packages.torch: choose magma at the expression level
Date: Mon, 20 Nov 2023 16:03:22 +0000
Message-ID: <268746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268746
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...instead of at the callPackage site.
Addresses https://github.com/NixOS/nixpkgs/issues/268736

## Description of changes

## Things done

- Built on platform(s)
  - [x] x86_64-linux
    - [x] `nix build -f './.' --arg config '{ cudaSupport = true; cudaCapabilities = [ "8.6" ]; enableForwardCompat = false; allowUnfree = true; }' -L python3Packages.torch`
    - [x] `nix build -f './.' --arg config '{ rocmSupport = true; }' -L python3Packages.torch`
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

The closures seem right at least at at the first glance:
```
❯ nix-store --query --tree "$(nix path-info --derivation -f './.' --arg config '{ cudaSupport = true; cudaCapabilities = [ "8.6" ]; enableForwardCompat = false; allowUnfree = true; }' -L python3Packages.torch)"  | grep magma
├───/nix/store/ka4cmwshy2kwysp5l23dnfk307zlhc42-magma-2.7.2.drv
...
❯ nix path-info --derivation -f './.' --arg config '{ cudaSupport = true; cudaCapabilities = [ "8.6" ]; enableForwardCompat = false; allowUnfree = true; }' -L magma-cuda-static
/nix/store/ka4cmwshy2kwysp5l23dnfk307zlhc42-magma-2.7.2.drv
❯ nix-store --query --tree "$(nix path-info --derivation -f './.' --arg config '{ rocmSupport = true; }' -L python3Packages.torch)"  | grep magma
├───/nix/store/7rhy42dh4nhi56alfyh8q9322kz9c6xz-magma-2.7.2.drv
...
❯ nix path-info --derivation -f './.' --arg config '{ rocmSupport = true; }' -L magma-hip
/nix/store/7rhy42dh4nhi56alfyh8q9322kz9c6xz-magma-2.7.2.drv
```
CC @NixOS/cuda-maintainers @NixOS/rocm-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/pull/268746
base-commit: 5e092fbdd9f73f465271a6df48b5cbee3b4742d7
