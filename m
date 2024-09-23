From: "plaflamme" <plaflamme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: qemu
Date: Mon, 23 Sep 2024 17:32:09 +0000
Message-ID: <344013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344013
X-GitHub-Login: plaflamme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

In my case, this is happening when trying to switch to my configuration after updating flake dependencies, so, something like:
```
darwin-rebuild switch --flake .
```
I believe `qemu` is being brough in from `pkgs.colima`

### Build log
```
error: builder for '/nix/store/czyw7yx2ywwf7bzndsdkmc9zlfsh5qpa-qemu-9.1.0.drv' failed with exit code 1;
       last 10 log lines:
       > [960/6499] Compiling C object libblock.a.p/block_stream.c.o
       > [961/6499] Compiling C object libblock.a.p/block_curl.c.o
       > [962/6499] Compiling C object libblockdev.a.p/block_export_export.c.o
       > [963/6499] Compiling C object libblockdev.a.p/job-qmp.c.o
       > [964/6499] Compiling C object libblockdev.a.p/blockdev-nbd.c.o
       > [965/6499] Compiling C object libblockdev.a.p/iothread.c.o
       > [966/6499] Compiling C object libblock.a.p/block_iscsi.c.o
       > [967/6499] Compiling C object libblockdev.a.p/blockdev.c.o
       > [968/6499] Compiling C object libblockdev.a.p/nbd_server.c.o
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/czyw7yx2ywwf7bzndsdkmc9zlfsh5qpa-qemu-9.1.0.drv'.
error: 1 dependencies of derivation '/nix/store/lwjxxnslgdfcdq5lj9mlcm0004lgmc6y-colima-0.7.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g9cvlygapzawvr89kjs1d92p61hbrb5g-home-manager-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qp1bvhb3grqzprd8rvy0k9hpqh8965ac-home-manager-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8v28nchmdnjvgfgaparbd9fk29ax7mnx-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/77pr1fbwwfd8fbirzjv5rn3j8hp1lqx7-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7acyh4vrxkq983kgq736rd5h9gpn0vrb-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qwsqlkl1hcggwpw4wkkpwqlrsjj3mh4w-activation-philippe.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hv1l74jma035y9znf6x5ilk5ykxps9j2-darwin-system-24.11.20240906.574d1ea+darwin4.7655918.drv' failed to build
```
And the derivation log itself is attached:

[build.txt](https://github.com/user-attachments/files/17101481/build.txt)

### Additional context

N/A

### Notify maintainers

### Metadata
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344013
