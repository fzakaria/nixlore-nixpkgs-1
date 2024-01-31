From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Similar derivations: cargo-espflash and espflash
Date: Wed, 31 Jan 2024 09:57:02 +0000
Message-ID: <285240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285240
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Recently (https://github.com/NixOS/nixpkgs/pull/275490) the new package `espflash` was added to nixpkgs.
But the outputs are extremely similar to the existing package `cargo-espflash`, except that it doesn't contain the cargo wrapper executable:

```
$ nix build .#espflash
$ find ./result/
./result/
./result/bin
./result/bin/espflash
$ nix build .#cargo-espflash
$ find ./result/
./result/
./result/bin
./result/bin/cargo-espflash
./result/bin/espflash
```

and the nixpkgs source files for [espflash](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/embedded/espflash/default.nix) and the existing [cargo-espflash](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/rust/cargo-espflash/default.nix) are very similar as well.

Does it really make sense to have them as completly separate derivations? It confused me for a while trying to find out if there were any non-obvious differences.

@matthiasbeyer @newAM

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/285240
