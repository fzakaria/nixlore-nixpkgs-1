From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: checksec expects `sed` at `/bin/sed` on NixOS
Date: Fri, 27 Oct 2023 07:17:56 +0000
Message-ID: <263720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263720
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `checksec` package expects `sed` to be available at `/bin/sed`, which is not fulfilled on NixOS unless in an FHS environment.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix shell nixpkgs#checksec`
2. `checksec /bin/sh`

### Expected behavior
Security information about the binary being checked should show up.

### Notify maintainers
@thoughtpolice 
@globin 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.7, NixOS, 23.11 (Tapir), 23.11.20231016.ca012a0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263720
