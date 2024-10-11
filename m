From: "BlaiZephyr" <BlaiZephyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ida-free: https://web.archive.org/ is unreachable
Date: Fri, 11 Oct 2024 12:48:05 +0000
Message-ID: <347919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347919
X-GitHub-Login: BlaiZephyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
try installing ida-free  will fail because the source url is unreachable.

Steps to reproduce the behavior:
`nix-shell -p ida-free`

there will be a hash mismatch, fixing it will show that the site is unreachable, also doublechecked with ping:
```
❯ ping web.archive.org
PING web.archive.org (207.241.237.3) 56(84) Bytes an Daten.
^C
--- web.archive.org ping-Statistik ---
46 Pakete übertragen, 0 empfangen, 100% packet loss, time 46094ms
```
### Build log
```
trying https://web.archive.org/web/20240330140328/https://out7.hex-rays.com/files/idafree84_linux.run
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:02:13 --:--:--     0
curl: (28) Failed to connect to web.archive.org port 443 after 133979 ms: Could not connect to server
```
### Additional context
this would be easily fixable but i can't find any resource without registering myself on the website. so i hope msanft can figure this one out :)
### Notify maintainers
@msanft

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.54, NixOS, 24.11 (Vicuna), 24.11.20241009.5633bcf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/60sn02zhawl3kwn0r515zff3h6hg6ydz-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347919
