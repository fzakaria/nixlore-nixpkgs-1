From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Impossible to override arguments of rustPlatform.fetchCargoVendor
Date: Mon, 09 Jun 2025 19:45:05 +0000
Message-ID: <415397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415397
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's practically impossible to override the src and hash arguments of `rustPlatform.fetchCargoVendor`. You can copy code from Nixpkgs and try to reuse `vendorStaging`, but there's a clear issue here.

The switch from `fetchCargoTarball` to `fetchCargoVendor` broke the [previous way](https://discourse.nixos.org/t/is-it-possible-to-override-cargosha256-in-buildrustpackage/4393/3) of using `overrideAttrs`and setting `src` and `outputHash`.

I'm unsure how to amend this myself as the FOD in `fetchCargoVendor` is wrapped. Maybe something like `lib.extendMkDerivation` could be used here?

---

The issue with `buildRustPackage` not yet fully utilizing `finalAttrs` is adjacent but not directly in the scope of this issue, but I'll document it here regardless:
```nix
let
  pkgs = import <nixpkgs> {};
  myPkg = pkgs.rustPlatform.buildRustPackage {
    name = "example";
    src = pkgs.hello;
    cargoHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
  };
in
(myPkg.overrideAttrs { cargoHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABB="; }).cargoDeps
== myPkg.cargoDeps

# These should be inequal but they aren't
```
Related:

@9999years @amesgen @ShamrockLee

https://github.com/NixOS/nixpkgs/pull/194475#issuecomment-2685852154 https://github.com/NixOS/nixpkgs/issues/107070 https://github.com/NixOS/nixpkgs/pull/382550

---
GitHub: https://github.com/NixOS/nixpkgs/issues/415397
