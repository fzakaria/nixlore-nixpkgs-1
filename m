From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: curl: (77) error setting certificate file
Date: Sat, 26 Oct 2024 00:22:56 +0000
Message-ID: <351312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351312
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Starting with commit f829274128e2feb3a0e238ed90a6c0a8b1664cf9, Nix on my system is unable to download any packages, resulting in output like this:

```
these 2 derivations will be built:
  /nix/store/7pmnsnhc1l8s2q29z1hfvvcgwc445cvz-node-v22.10.0.tar.xz.drv
  /nix/store/fv893kirwawhrsb8ra63zmcidlfx69fg-nodejs-22.10.0.drv
building '/nix/store/7pmnsnhc1l8s2q29z1hfvvcgwc445cvz-node-v22.10.0.tar.xz.drv'...
error checking the existence of https://tarballs.nixos.org/sha256/:
curl: (77) error setting certificate file: /etc/ssl/certs/ca-certificates.crt

trying https://nodejs.org/dist/v22.10.0/node-v22.10.0.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (77) error setting certificate file: /etc/ssl/certs/ca-certificates.crt
error: cannot download node-v22.10.0.tar.xz from any mirror
error: builder for '/nix/store/7pmnsnhc1l8s2q29z1hfvvcgwc445cvz-node-v22.10.0.tar.xz.drv' failed with exit code 1;
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Update nodejs or any other package that would require a download
2. `nix-build -A nodejs_22` (or whatever package you updated)

### Expected behavior

```
trying https://nodejs.org/dist/v22.10.0/node-v22.10.0.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 44.8M  100 44.8M    0     0  12.3M      0  0:00:03  0:00:03 --:--:-- 12.3M
```

### Additional context

Using `git bisect`, I narrowed down the problem to commit f829274128e2feb3a0e238ed90a6c0a8b1664cf9. I don't have enough Nix knowledge to fix it myself.

### Notify maintainers

@LeSuisse 

### Metadata

```
% nix-shell -p nix-info --run "nix-info -m" --show-trace --extra-experimental-features flakes
 - system: `"x86_64-darwin"`
 - host os: `Darwin 24.0.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `not found`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351312
