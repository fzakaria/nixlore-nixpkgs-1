From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: new nixos-rebuild switch hang forever
Date: Sun, 03 Nov 2024 17:54:34 +0000
Message-ID: <353450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353450
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After upgrading to latest unstable (7ffd9ae656aec493492b44d0ddfb28e79a1ea25d), I found my system is using the the ng nixos-rebuild switch. Which always hang indefinitely without any meaningful error messages.

```
building the system configuration...
activating the configuration...
sops-install-secrets: Imported /etc/ssh/ssh_host_ed25519_key as age key with fingerprint xxx
setting up /etc...
sops-install-secrets: Imported /etc/ssh/ssh_host_ed25519_key as age key with fingerprint xxx
Setting up sops templates...
reloading user units for me...
restarting sysinit-reactivation.target
```
It always stuck on restarting sysinit-reactivation.target.

journalctl -u nixos-rebuild-switch-to-configuration.service
```
Nov 04 01:30:51 ge systemd[1]: Starting /nix/store/sf6y4arqcm100rnnl3dhpg732i774zp6-coreutils-9.5/bin/true...
Nov 04 01:30:51 ge systemd[1]: Started /nix/store/sf6y4arqcm100rnnl3dhpg732i774zp6-coreutils-9.5/bin/true.
Nov 04 01:30:51 ge systemd[1]: nixos-rebuild-switch-to-configuration.service: Deactivated successfully.
Nov 04 01:30:51 ge systemd[1]: Starting /nix/store/4ybal6rxnh3slnz644iv769b1374w88k-nixos-system-ge-24.11.20241102.7ffd9ae/bin/switch-to-configuration switch...
Nov 04 01:30:51 ge systemd[1]: Started /nix/store/4ybal6rxnh3slnz644iv769b1374w88k-nixos-system-ge-24.11.20241102.7ffd9ae/bin/switch-to-configuration switch.
Nov 04 01:30:52 ge nixos[2600]: switching to system configuration /nix/store/4ybal6rxnh3slnz644iv769b1374w88k-nixos-system-ge-24.11.20241102.7ffd9ae
```

How do I troubleshot this further this case?

In #313696 someone proposed `services.tcsd.enable = false;`, but I guess that's only specific to his case, I don't have TPM or tcsd enabled at all.

Also if I just restart my pc, I can see the new generation is there as expected in the boot menu, so I believe everything just worked as expected but somehow switch just hang for some reason forever?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353450
