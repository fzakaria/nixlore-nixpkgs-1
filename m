From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: php fails to cross compile on riscv64
Date: Sat, 11 May 2024 21:01:59 +0000
Message-ID: <310933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310933
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Cross compilation fails with

```
Installing build environment:     /nix/store/yrr8ii7rq2h62wiw06bv4b4nibj4g72s-php-riscv64-unknown-linux-gnu-8.2.19/lib/build/
Installing helper programs:       /nix/store/yrr8ii7rq2h62wiw06bv4b4nibj4g72s-php-riscv64-unknown-linux-gnu-8.2.19/bin/
Installing PEAR environment:      /nix/store/yrr8ii7rq2h62wiw06bv4b4nibj4g72s-php-riscv64-unknown-linux-gnu-8.2.19/lib/php/
mkdir: cannot create directory '/nix/store/yrr8ii7rq2h62wiw06bv4b4nibj4g72s-php-riscv64-unknown-linux-gnu-8.2.19/bin': File exists
  program: phpize
  program: php-config
Installing man pages:             /nix/store/yrr8ii7rq2h62wiw06bv4b4nibj4g72s-php-riscv64-unknown-linux-gnu-8.2.19/share/man/man1/
Installing PHP CLI man page:      /nix/store/yrr8ii7rq2h62wiw06bv4b4nibj4g72s-php-riscv64-unknown-linux-gnu-8.2.19/share/man/man1/
Installing PHP CGI man page:      /nix/store/yrr8ii7rq2h62wiw06bv4b4nibj4g72s-php-riscv64-unknown-linux-gnu-8.2.19/share/man/man1/
  page: phpize.1
Generating phar.phar
Skipping phar.phar generating during cross compilation
/nix/store/h3bhzvz9ipglcybbcvkxvm4vg9lwvqg4-bash-5.2p26/bin/bash: line 1: /build/php-8.2.19/sapi/cli/php: cannot execute binary file: Exec fo>
make[1]: *** [Makefile:451: install-pear-installer] Error 126
make: *** [Makefile:456: install-pear] Error 2
make: *** Waiting for unfinished jobs....
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. cd nixpkgs
2. nix build .#pkgsCross.riscv64.php

### Expected behavior
Builds without error

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.9, NixOS, 23.11 (Tapir), 23.11.20240509.9a9960b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/310933
