From: "mtzanidakis" <mtzanidakis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cups-brother-hl1210w installed; driver not available on CUPS
Date: Wed, 22 Nov 2023 09:07:15 +0000
Message-ID: <269142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269142
X-GitHub-Login: mtzanidakis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there

### Describe the bug
I installed `cups-brother-hl1210w` but the driver is not available on CUPS; the printer (Brother HL-1223WE)  is detected correctly.
My system is on `nixos-unstable`. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add to configuration.nix
```
  services = {
    avahi = {
      enable = true;
      nssmdns = true;
      openFirewall = true;
    };

    printing = {
      enable = true;
      drivers = with pkgs; [
        cups-brother-hl1210w
      ];
    };
  };
```
2. Try to add the printer on CUPS.

### Metadata
```
% nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.1-zen1, NixOS, 23.11 (Tapir), 23.11.20231119.e4ad989`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - channels(manolis): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 
% lpinfo -v
network dnssd://Brother%20HL-1210W%20series._pdl-datastream._tcp.local/?uuid=XXX-XXX
network dnssd://Brother%20HL-1210W%20series._printer._tcp.local/?uuid=XXX-XXX

% lpstat -v -p
lpstat: No destinations added.
lpstat: No destinations added.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269142
