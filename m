From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: x11-fonts gunzip: cannot execute: required file not found
Date: Wed, 13 Nov 2024 09:30:56 +0000
Message-ID: <355634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355634
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
On latest nix-unstable channel, I run `nixos-rebuild --impure --flake ...`

### Build log

```
error: builder for '/nix/store/8rixkgs68h9q5syk8cwxv2bfh805l7p0-X11-fonts.drv' failed with exit code 127;
       last 1 log lines:
       > /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 6: /nix/store/qfc6wq1wpxvkkjqa6xr5685ip97qc3sr-gzip-1.13/bin/gunzip: cannot execute: required file not found
       For full logs, run 'nix log /nix/store/8rixkgs68h9q5syk8cwxv2bfh805l7p0-X11-fonts.drv'.
error: 1 dependencies of derivation '/nix/store/dql6x4hrmi54v7z196d36kzybydmamf8-system-path.drv' failed to build
```

`nix log` option is about as short, so I just show the error that has already been printed out when I ran the command.

### Additional context

I have tried removing the eval-cache-* in /root/.nix, but this still happen.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355634
