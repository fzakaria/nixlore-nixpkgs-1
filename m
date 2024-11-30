From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Feature request] add `--system` argument support to `nixos-rebuild`
Date: Sat, 30 Nov 2024 12:44:40 +0000
Message-ID: <360406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360406
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I have the following workflow:

1. build a system from a flake on a powerful machine (e.g. `nix build --print-out-paths --no-link .#nixosConfigurations.remote.config.system.build.toplevel`) and get an output path
2. push the output path to an `attic` instance (e.g. `nix shell nixpkgs#attic-client -c attic push mycache /nix/store/...`)
3. on a remote machine, execute `sudo nix-env -p /nix/var/nix/profiles/system --set /nix/store/... && sudo /nix/var/nix/profiles/system/bin/switch-to-configuration switch`

This way I can evaluate and build a system closure for an underpowered machine (1 cpu core, 1G of RAM).

Would be nice to be able to do `nixos-rebuild switch --system /nix/store/...` instead of remembering that weird long command (3).

The `nixos-install` [already have this feature](https://github.com/NixOS/nixpkgs/blob/7a6eb7e69dccde9604a5e22fbd259ad6edfac79f/pkgs/by-name/ni/nixos-install/nixos-install.sh#L39).

cc @thiagokokada (nixos-rebuild-ng)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360406
