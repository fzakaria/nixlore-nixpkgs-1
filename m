From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cosmic cache miss
Date: Thu, 03 Apr 2025 16:07:57 +0000
Message-ID: <395791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395791
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When enabling cosmic with `services.desktopManagers.cosmic.enable = true`, `cosmic-comp` doesn't get pulled from the cache, but gets build locally which can take 12G+ of ram and 15+ minutes.

It's caused by [turning off XWayland for cosmic-comp](https://github.com/nixos/nixpkgs/blob/2c8d3f48d33929642c1c12cd243df4cc7d2ce434/nixos/modules/services/desktop-managers/cosmic.nix#L49). Should we:
- introduce a new top level cosmic-comp package without XWayland so Hydra can build it
- or turn XWayland off by default at the package level
- or something else?

cc @thefossguy @HeitorAugustoLN @nyabinary @ahoneybun

---
GitHub: https://github.com/NixOS/nixpkgs/issues/395791
