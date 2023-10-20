From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: install-grub.sh: line 5: mktemp: command not found
Date: Fri, 20 Oct 2023 10:46:22 +0000
Message-ID: <262266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262266
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I try to ``nixos-rebuild switch``, I get:
```console
building Nix...
building the system configuration...
trace: warning: Text based config is deprecated, dnsmasq now supports `services.dnsmasq.settings` for an attribute-set based config
updating GRUB 2 menu...
/nix/store/k0yb1l11vn96cd6r42f22y31aph66gpz-install-grub.sh: line 5: mktemp: command not found
warning: error(s) occurred while switching to the new configuration
The connection is closed
```

I also tried booting into older generations, but that doesn't fix the problem.
Currently I'm in the process of running ``nix-store --verify --check-contents``.


### Steps To Reproduce
Steps to reproduce the behavior:
1. run ``nixos-rebuild switch``
2. see above error ? 


### Expected behavior
No error.


### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.7, NixOS, 23.11 (Tapir), 23.11pre536534.ca012a02bf83`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/262266
