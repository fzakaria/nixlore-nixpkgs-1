From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rsync build varies according to kernel cmdline ipv6.disable
Date: Fri, 29 Nov 2024 15:58:48 +0000
Message-ID: <360152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360152
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Rsync is not currently reproducible. Upstream issue: https://github.com/RsyncProject/rsync/issues/675

On nixos-unstable:

```
nix build --rebuild nixpkgs/23e89b7da85c3640bbc2173fe04f4bd114342367#rsync
```

(or `nix-build --check -A rsync` from that commit)

Reports:

```
error: derivation '/nix/store/gppvg32hwnf1h9dvf38mjwfrs74s12jz-rsync-3.3.0.drv' may not be deterministic: output '/nix/store/x850848v3xl4wxjqzc3q9jp7j6fbkh27-rsync-3.3.0' differs from '/nix/store/x850848v3xl4wxjqzc3q9jp7j6fbkh27-rsync-3.3.0.check'
```

Diffoscope output for the two paths show only the binaries differ, and they differ in various virtual addresses: [rsync-diffoscope.txt.gz](https://github.com/user-attachments/files/17961249/rsync-diffoscope.txt.gz)


### Steps to reproduce

* Grab rsync from cache.nixos.org.
* Attempt to rebuild it.

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.9, NixOS, 25.05 (Warbler), 25.05.20241119.23e89b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360152
