From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: new switch-to-configuration-ng: Failed to run user activation...
Date: Thu, 13 Jun 2024 09:25:20 +0000
Message-ID: <319529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319529
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blame/d2679dcbf1a032b0583915a8e3f9faffe936e9f1/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs#L1671

when attempting to nixos-rebuild on a wsl instance I am getting this
```log
/nix/store/xj3icmv6yp869q7x0bvkvm5g3jda9b1r-nixos-system-wsl-24.11.20240612.57d6973/bin/switch-to-configuration switch

activating the configuration...
--- diff to current-system
<<< /run/current-system
>>> /nix/store/xj3icmv6yp869q7x0bvkvm5g3jda9b1r-nixos-system-wsl-24.11.20240612.57d6973
No version or selection state changes.
Closure size: 645 -> 645 (0 paths added, 0 paths removed, delta +0, disk usage +0B).
---
setting up /etc...
setting up /bin...
setting up /bin/login...
sops-install-secrets: Imported /etc/ssh/ssh_host_rsa_key as GPG key with fingerprint 6cc739adb08686e46c9a438a7745b1977c437fc1
sops-install-secrets: Imported /etc/ssh/ssh_host_ed25519_key as age key with fingerprint age1w42mwytnct7j978vz9wxn65g74f89uwzx27y8dhjxzkukjnrpdys9df55x
setting up /sbin/init shim...
reloading user units for sedlund...
Error: Failed to run user activation for sedlund

Caused by:
    Permission denied (os error 13)
```
This error message is not great.  How can I find out what is breaking?

tag @jmbaur

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319529
