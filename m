From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ranger: Can't `. ranger` to keep current directory
Date: Sat, 04 Nov 2023 11:14:11 +0000
Message-ID: <265438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265438
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In most distributions, one is able to e.g. `alias r=". ranger"` in their shell. Sourcing the `ranger` entry point script makes it preserve the current directory to the one that was being browsed in the file manager before quitting it.

However, this does not work in the nixpkgs version, because `ranger` is a `nixpkgs`-generated wrapper which uses `exec`, and thus cannot be sourced with the same effect.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `. ranger`
2. Browse to a different directory
3. Press `q` to quit Ranger

### Expected behavior
The user should be returned to shell, in the directory browsed to in step 2.

### Additional context
https://github.com/ranger/ranger/blob/136416c7e2ecc27315fe2354ecadfe09202df7dd/ranger.py#L6-L24

### Notify maintainers
@toonn @magnetophon

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.4-arch2-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/l3bc30i71qshxa3mdj3dy8dj7zwqkh6s-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265438
