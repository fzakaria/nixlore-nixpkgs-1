From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "warning: system.stateVersion is not set" with no channels configured
Date: Tue, 02 Apr 2024 10:49:46 +0000
Message-ID: <300925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300925
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If you are using NixOS without channels configured, nixos-rebuild systematically throws "warning: system.stateVersion is not set", even though it is set in configuration.nix.

### Steps To Reproduce
Steps to reproduce the behavior:
1. ``nix-channel --remove nixos``
2. ``nixos-rebuild build -I nixpkgs=/root/nixpkgs``

### Additional context

Fixing ``NIX_PATH="nixpkgs=/root/nixpkgs:nixos=/root/nixpkgs:nixos-config=/etc/nixos/configuration.nix"`` (to remove the reference to the non-existent channel) does not improve the situation.

stateVersion can be read with nix-instantiate, only nixos-rebuild seems affected:
```
# nix-instantiate --eval '<nixos/nixos>' -A config.system.stateVersion 
"21.05"
```
Running NixOS 23.11.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300925
