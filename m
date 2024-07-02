From: "Isukiipko" <Isukiipko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cant upgrade to unstable nixos
Date: Tue, 02 Jul 2024 18:22:35 +0000
Message-ID: <324116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324116
X-GitHub-Login: Isukiipko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
So im upgrading nixos to unstable (from 24.05) and i get a bunch of errors i cant seem to fix

### Steps To Reproduce
Steps to reproduce the behavior:
1. add the unstable nixos channel using `sudo nix-channel --add https://channels.nixos.org/nixos-unstable nixos`
2. upgrade to the new nixos channel `nixos-rebuild switch --upgrade`

### Expected behavior
Just update and get good to go with the unstable release

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/173860581/b21a0d3e-05d5-4258-9f20-3295816d5569)

### Additional context
i had already screwed "something" (??) up which is evident in these errors from earlier when all i did was rebuild the config
![image](https://github.com/NixOS/nixpkgs/assets/173860581/f6d6f4a6-ca6c-45c6-b21b-84a222058575)

[isukiipko@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
```
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixos' does not exist, ignoring
error:
       … <borked>

         at «none»:0: (source not available)

       … while calling the 'import' builtin

         at «string»:1:18:

            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (nix-info) ]; } ""
             |                  ^

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)

       at «none»:0: (source not available)

---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/324116
