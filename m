From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bluetooth.target is enabled even hardware.bluetooth.enable is false
Date: Sun, 11 Aug 2024 09:05:12 +0000
Message-ID: <333885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333885
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
bluetooth.target is enabled even hardware.bluetooth.enable is false

### Steps To Reproduce
Steps to reproduce the behavior:
```
[kcynk@87a9f8f3b6a231:~] grep -i bluetooth /etc/nixos/configuration.nix
  hardware.bluetooth.enable = false;
  
[kcynk@87a9f8f3b6a231:~] systemctl status bluetooth.target
● bluetooth.target - Bluetooth Support
     Loaded: loaded (/etc/systemd/system/bluetooth.target; linked; preset: enabled)
     Active: active since Sun 2024-08-11 10:18:55 CEST; 40min ago
 Invocation: b26809f8f7b546499693a09ff1de0b28
       Docs: man:systemd.special(7)
```

### Screenshots
![Screenshot from 2024-08-11 11-03-58](https://github.com/user-attachments/assets/ef0511e7-a018-485c-9d67-963147aefa58)


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
[kcynk@87a9f8f3b6a231:~] sudo nix-shell -p nix-info --run "nix-info -m"
Place your finger on the fingerprint reader
this path will be fetched (0.01 MiB download, 0.05 MiB unpacked):
  /nix/store/1r32fki5z5ivgaikgh8pq0r6vz3b0jpj-stdenv-linux
copying path '/nix/store/1r32fki5z5ivgaikgh8pq0r6vz3b0jpj-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.44, NixOS, 24.11 (Vicuna), 24.11pre664135.5e0ca22929f3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333885
