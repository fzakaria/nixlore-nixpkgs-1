From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/steam: FHS env adds 1 additional gigabyte to closure, compared to previously
Date: Thu, 02 Jan 2025 20:17:51 +0000
Message-ID: <370359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370359
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

After a recent rebuild, closure size went up by over a gigabyte.

## Steps To Reproduce

Example config:
```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs =
    { nixpkgs, ... }:
    {
      nixosConfigurations.test = nixpkgs.lib.nixosSystem {
        modules = [
          (
            { modulesPath, pkgs, ... }:
            {
              imports = [ "${modulesPath}/profiles/minimal.nix" ];

              boot.loader.grub.enable = false;
              fileSystems."/".device = "nodev";
              nixpkgs.hostPlatform = "x86_64-linux";
              system.stateVersion = "24.05";

              # custom config
              nixpkgs.config.allowUnfree = true;

              programs = {
                steam.enable = true;

                sway = {
                  enable = true;
                  package = pkgs.swayfx;
                  extraPackages = [ ];
                };
              };
            }
          )
        ];
      };
    };
}
```
## Expected behavior

No significant closure size increase.

## Screenshots

## Additional context

Bad commit: 94b8d2940532ad97234e7b757ea8925b61ab0696
Good commit: da04282d8f29b86054a6fdcde1d1d9542e0694a4

Bisecting further was hindered by broken commits, here's the full bisect log though:
```
git bisect log 
git bisect start '--first-parent'
# status: waiting for both good and bad commits
# good: [6f50feb417b36bf4ab4469d17cf94cc00a08c628] rosa: 1.2.48 -> 1.2.49 (#367338)
git bisect good 6f50feb417b36bf4ab4469d17cf94cc00a08c628
# status: waiting for bad commit, 1 good commit known
# bad: [4726042dacdd7fcc9fb6f12e59732cc953e03356] Merge master into staging-next
git bisect bad 4726042dacdd7fcc9fb6f12e59732cc953e03356
# bad: [15210e5a9eb08043cb3a84b6381832578676f2a4] Merge master into staging-next
git bisect bad 15210e5a9eb08043cb3a84b6381832578676f2a4
# bad: [9ce61799e1a657e21aad495ed277e0188866f0b4] netperf: gcc-14 fixes (#361922)
git bisect bad 9ce61799e1a657e21aad495ed277e0188866f0b4
# skip: [0a03e6a3da43619184e66a7ae1795b3f2be88fa2] uv: 0.5.5 -> 0.5.6 (#361652)
git bisect skip 0a03e6a3da43619184e66a7ae1795b3f2be88fa2
# bad: [94b8d2940532ad97234e7b757ea8925b61ab0696] [staging-next] various python fixes (#363255)
git bisect bad 94b8d2940532ad97234e7b757ea8925b61ab0696
# skip: [56e4b058ae67d896b824ed23a7f25400140be765] python3Packages.immutables: 0.20 -> 0.21; fix python 3.13 (#362295)
git bisect skip 56e4b058ae67d896b824ed23a7f25400140be765
# skip: [0597be32bd4ff9313ce3228db1924fbdef785129] Merge master into staging-next
git bisect skip 0597be32bd4ff9313ce3228db1924fbdef785129
# good: [da04282d8f29b86054a6fdcde1d1d9542e0694a4] Merge master into staging-next
git bisect good da04282d8f29b86054a6fdcde1d1d9542e0694a4
# skip: [43c5cd56190c2538c6f0dadeaa8effaf2aa26724] rustc: use llvm-strip instead of /usr/bin/strip on darwin (#362388)
git bisect skip 43c5cd56190c2538c6f0dadeaa8effaf2aa26724
# skip: [5f9439fc05c9469d5256a0545505fe4e9149490c] Merge remote-tracking branch 'origin/master' into staging-next
git bisect skip 5f9439fc05c9469d5256a0545505fe4e9149490c
```
## Metadata

## Notify maintainers

@NixOS/steam

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370359
