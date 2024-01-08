From: "m1dugh" <m1dugh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GLIBC 2.38 linking error with fsanitize with nixpkgs/nixos-23.11
Date: Mon, 08 Jan 2024 22:41:17 +0000
Message-ID: <279706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279706
X-GitHub-Login: m1dugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
With nixpkgs 23.11, when building a C project with automake using -fsanitize=address flags, a build error occurs involving `libstdc++`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a C project with automake
2. Compile and link with -fsanitize=address

### Observed behavior
```
...
/nix/store/1fn92b0783crypjcxvdv6ycmvi27by0j-binutils-2.40/bin/ld:
/nix/store/myw67gkgayf3s2mniij7zwd79lxy8v0k-gcc-12.3.0-lib/lib/libstdc++.so.6:
undefined reference to `__isoc23_strtoul@GLIBC_2.38'
collect2: error: ld returned 1 exit status
```

### Expected behavior
Proper linking not involving `libstdc++`.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.45, NixOS, 23.05 (Stoat), 23.05.20230815.bfd953b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(user): `"home-manager-23.05.tar.gz"`
 - nixpkgs: `/nix/store/zq7ldyawbgkjhj0k0fphrds5dphm4ksy-source`
```
PS: This has been run using a flake running `nixpkgs/nixos-23.11`, despite the environment, and works properly in `nixpkgs/nixos-23.05`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279706
