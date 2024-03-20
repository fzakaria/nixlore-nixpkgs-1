From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ddcci-driver
Date: Wed, 20 Mar 2024 01:02:23 +0000
Message-ID: <297312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297312
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Add `config.boot.kernelPackages.ddcci-driver;` to your kernel modules on `linux_latest` - Specifically 6.8.1 at the moment.

### Build log
```
ddcci-driver> /build/source/ddcci/ddcci.c: In function 'ddcci_detect':
ddcci-driver> /build/source/ddcci/ddcci.c:1669:9: error: implicit declaration of function 'strlcpy'; did you mean 'strscpy'? [-Werror=implicit-function-declaration]
ddcci-driver>  1669 |         strlcpy(info->type, (outer_addr == DDCCI_DEFAULT_DEVICE_ADDR) ? "ddcci" : "ddcci-dependent", I2C_NAME_SIZE);
ddcci-driver>       |         ^~~~~~~
ddcci-driver>       |         strscpy
ddcci-driver> /build/source/ddcci/ddcci.c: At top level:
ddcci-driver> /build/source/ddcci/ddcci.c:1827:27: error: 'I2C_CLASS_DDC' undeclared here (not in a function); did you mean 'I2C_CLASS_SPD'?
ddcci-driver>  1827 |         .class          = I2C_CLASS_DDC,
ddcci-driver>       |                           ^~~~~~~~~~~~~
ddcci-driver>       |                           I2C_CLASS_SPD
ddcci-driver> cc1: some warnings being treated as errors
ddcci-driver> make[4]: *** [/nix/store/0rpkcbcrr8wx2rx889psyqbaw9wyi5x6-linux-6.8.1-dev/lib/modules/6.8.1/source/scripts/Makefile.build:243: /build/source/ddcci/ddcci.o] Error 1
ddcci-driver> make[3]: *** [/nix/store/0rpkcbcrr8wx2rx889psyqbaw9wyi5x6-linux-6.8.1-dev/lib/modules/6.8.1/source/Makefile:1921: /build/source/ddcci] Error 2
ddcci-driver> make[2]: *** [/nix/store/0rpkcbcrr8wx2rx889psyqbaw9wyi5x6-linux-6.8.1-dev/lib/modules/6.8.1/source/Makefile:240: __sub-make] Error 2
ddcci-driver> make[2]: Leaving directory '/nix/store/0rpkcbcrr8wx2rx889psyqbaw9wyi5x6-linux-6.8.1-dev/lib/modules/6.8.1/build'
ddcci-driver> make[1]: *** [Makefile:38: ddcci.ko] Error 2
ddcci-driver> make[1]: Leaving directory '/build/source/ddcci'
ddcci-driver> make: *** [Makefile:28: ddcci] Error 2

```
### Additional context

I'm trying to set up my desktop so I can control the backlights.

### Notify maintainers

As there is currently [none listed](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/os-specific/linux/ddcci/default.nix#L39) I think what I'll do is the same as the [last time this happened](https://github.com/NixOS/nixpkgs/issues/245395) and @ the same people

@erdnaxe @ElvishJerricco @sweenu

(Sorry if you're the wrong people to ping!)

### Metadata

Please run `"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.1, NixOS, 23.11 (Tapir), 23.11.20240317.614b461`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/27rg15w6bjjh2hkbdqajhvqd7b02v5cb-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297312
