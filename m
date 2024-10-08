From: "sunng87" <sunng87@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failed to build clojure on ubuntu 20.04
Date: Tue, 08 Oct 2024 22:53:25 +0000
Message-ID: <347362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347362
X-GitHub-Login: sunng87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm installing clojure package with its dependency override to jdk21_headless. And getting build error.

### Steps To Reproduce
Steps to reproduce the behavior:
1. installing clojure package by specifying: `(pkgs.clojure.override { jdk = pkgs.jdk21_headless; })`
2. trigger build, for me it's home-manager switch

### Expected behavior

clojure package installed. I'm success with the installation on my archlinux. It only fails on my ubuntu 20.04 box. I tried a cleanup of `/nix` but with no luck.

### Screenshots
If applicable, add screenshots to help explain your problem.

```
these 4 derivations will be built:
  /nix/store/ssxiwwz21la9kcdn259svfww3rwnkhb3-clojure-1.12.0.1479.drv
  /nix/store/n1j6sib393vy4d1dhjf0xf3jqlh04xyi-home-manager-path.drv
  /nix/store/jnfqffpr6bgpyfbmpfa9804xl8xydyv0-activation-script.drv
  /nix/store/rn773r4gnac6zvwn7y1pjw0v12yvzs76-home-manager-generation.drv
building '/nix/store/ssxiwwz21la9kcdn259svfww3rwnkhb3-clojure-1.12.0.1479.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/gd24dj8d7wz45956343r88fq1jz1pn41-clojure-tools-1.12.0.1479.tar.gz
source root is clojure-tools
chmod: changing permissions of 'clojure-tools': Operation not permitted
error: builder for '/nix/store/ssxiwwz21la9kcdn259svfww3rwnkhb3-clojure-1.12.0.1479.drv' failed with exit code 1;
       last 4 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/gd24dj8d7wz45956343r88fq1jz1pn41-clojure-tools-1.12.0.1479.tar.gz
       > source root is clojure-tools
       > chmod: changing permissions of 'clojure-tools': Operation not permitted
       For full logs, run 'nix-store -l /nix/store/ssxiwwz21la9kcdn259svfww3rwnkhb3-clojure-1.12.0.1479.drv'.
```

### Additional context


### Notify maintainers

@jlesquembre


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-122-generic, Ubuntu, 22.04.5 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/nsun/.nix-defexpr/channels/nixpkgs`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347362
