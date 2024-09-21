From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nautilus-open-any-terminal: only set NAUTILUS_4_EXTENSION_DIR in non GNOME environment
Date: Sat, 21 Sep 2024 07:45:32 +0000
Message-ID: <343447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343447
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes regression after NixOS/nixpkgs#342104. Only export the env var on Non-GNOME setups, as on GNOME, it is exported by default.

https://github.com/NixOS/nixpkgs/pull/342104#issuecomment-2360197393

```
       error: The option `environment.sessionVariables.NAUTILUS_4_EXTENSION_DIR' has conflicting definition values:
       - In `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/x11/desktop-managers/gnome.nix': "/nix/store/460y50140b7aqisrayz7sdvg
13770ms8-system-path/lib/nautilus/extensions-4"
       - In `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/programs/nautilus-open-any-terminal.nix': "/nix/store/gdkjgj7yx127vdizrv37hs3z
rmyk1bzh-nautilus-python-4.0.1/lib/nautilus/extensions-4"
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/343447
base-commit: 40540ddd26318ca0804093cf3a097cf492966472
