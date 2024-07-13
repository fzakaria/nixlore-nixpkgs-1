From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rust build support doesn't use `NIX_LDFLAGS` in link flags
Date: Sat, 13 Jul 2024 22:11:19 +0000
Message-ID: <326944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326944
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I was trying to use `NIX_LDFLAGS` instead of `LD_LIBRARY_PATH` in ukmm to link extra runtime libraries, but ukmm would silently fail to start: https://github.com/NixOS/nixpkgs/pull/325139#discussion_r1676954757. I noticed that a bunch of other packages were defining `RUSTFLAGS` to handle this, so I just ended up using that instead, but it was surprising to see that `NIX_LDFLAGS` wouldn't work.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a rust package with `NIX_LDFLAGS` set
2. Notice that the libraries listed in `NIX_LDFLAGS` don't actually get linked in resulting binaries

### Expected behavior

`NIX_LDFLAGS` should link extra libraries in rust like it does with packages built with c.

### Notify maintainers

@zowoq @winterqt @figsoda

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.6, NixOS, 24.05 (Uakari), 24.05.20240623.e4509b3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/h5hhc58qp2rcv0f3d9di6569pxrpsi1j-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326944
