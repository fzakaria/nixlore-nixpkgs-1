From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boot.loader.timeout does not work with systemd-boot
Date: Tue, 07 Nov 2023 21:30:10 +0000
Message-ID: <266147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266147
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have the following bootloader settings, which haven't been changed in a long time. Recently, I noticed that the timeout wasn't activating anymore, and I had to manually select a profile each boot. Unfortunately, I'm not really sure when this change happened, but I believe it was somewhere between 1-4 weeks ago. I don't think it coincided to any changes in my configuration.
```
boot.loader = {
	systemd-boot.enable = true;
	efi.canTouchEfiVariables = true;
	timeout = 3;
};
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Use the config specified earlier. If that is not sufficient, I can provide more details of my setup.
2. Reboot and observe the bootloader timeout.

### Expected behavior
Timeout should count down before automatically selecting the default profile.

### Actual behavior
Timeout does not count down, and no profile is automatically selected.

### Notify maintainers

@dasJ @JulienMalka

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.9, NixOS, 23.11 (Tapir), 23.11pre541036.63678e9f3d3a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266147
