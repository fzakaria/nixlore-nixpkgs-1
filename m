From: "ahayzen" <ahayzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nix.optimise.dates` is a list of strings and is inconsistent with other "dates" that are a string
Date: Wed, 13 Mar 2024 21:34:05 +0000
Message-ID: <295718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295718
X-GitHub-Login: ahayzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Description of problem

`nix.optimise.dates` use a list a of strings instead of a string for it's value, this is inconsistent with many other fields used for the same purpose and called "dates", leading to confusion when they are near each other in a configuration file.

| Option | Type |
|-----------|----------|
| `nix.optimise.dates` | `listOf str` |
| `nix.gc.dates` | `str` |
| `system.autoUpgrade.dates` | `str` |
| `virtualisation.docker.autoPrune.dates` | `str` |

https://github.com/NixOS/nixpkgs/blob/51063ed4f2343a59fdeebb279bb81d87d453942b/nixos/modules/services/misc/nix-optimise.nix#L18
https://github.com/NixOS/nixpkgs/blob/51063ed4f2343a59fdeebb279bb81d87d453942b/nixos/modules/services/misc/nix-gc.nix#L24
https://github.com/NixOS/nixpkgs/blob/51063ed4f2343a59fdeebb279bb81d87d453942b/nixos/modules/tasks/auto-upgrade.nix#L77
https://github.com/NixOS/nixpkgs/blob/592047fc9e4f7b74a4dc85d1b9f5243dfe4899e3/nixos/modules/virtualisation/docker.nix#L144

# Expected result

I expected that `dates` would be consistent across the config and use a `str` everywhere (or at least a within the same domain eg all `nix.*.dates` act in the same way).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295718
