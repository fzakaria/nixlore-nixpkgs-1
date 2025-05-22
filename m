From: "dyamon" <dyamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "SSL certificate problem: unable to get local issuer certificate" on several packages
Date: Thu, 22 May 2025 18:25:40 +0000
Message-ID: <409848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409848
X-GitHub-Login: dyamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, since recently I started to see more and more packages failing to install with "SSL certificate problem: unable to get local issuer certificate".

I'm using nixpkgs unstable on a single-user installation of Nix on RHEL 9 (systemd and SELinux enabled). Using home-manager to manage packages and configuration installed by my user.

A self contained example of the problem is the following:
1. I added the following to my installed packages
```
    (dwarf-fortress-packages.dwarf-fortress-full.override {
      dfVersion = "0.47.05";
      theme = "gemset";
      enableIntro = false;
      enableFPS = true;
    })
```
2. Rebuilding and activating the generated environment with `nix build --show-trace ...` and `./result/activate` results in the following

```
error: builder for '/nix/store/n9gvfb7i20b1yvc6mlw5ddrkxy97qiwz-source.drv' failed with exit code 1;
       last 7 log lines:
       > exporting https://github.com/DFHack/dfhack.git (rev refs/tags/0.47.05-r8) into /nix/store/11km4klypjdkhgys6zxqprsbjjfwim01-source
       > Initialized empty Git repository in /nix/store/11km4klypjdkhgys6zxqprsbjjfwim01-source/.git/
       > fatal: unable to access 'https://github.com/DFHack/dfhack.git/': SSL certificate problem: unable to get local issuer certificate
       > fatal: unable to access 'https://github.com/DFHack/dfhack.git/': SSL certificate problem: unable to get local issuer certificate
       > fatal: unable to access 'https://github.com/DFHack/dfhack.git/': SSL certificate problem: unable to get local issuer certificate
       > fatal: unable to access 'https://github.com/DFHack/dfhack.git/': SSL certificate problem: unable to get local issuer certificate
       > Unable to checkout refs/tags/0.47.05-r8 from https://github.com/DFHack/dfhack.git.
       For full logs, run 'nix log /nix/store/n9gvfb7i20b1yvc6mlw5ddrkxy97qiwz-source.drv'.
error: 1 dependencies of derivation '/nix/store/a89qmjgimyg5fbivv5m7gzmxxrry9hgk-dfhack-0.47.05-r8.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v2qb6bmv0h23pqlvfgw3df3m7pkv6zzc-dwarf-fortress-base-env-0.47.05.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d2yypa9rkhlpihbfjznp88p6qghx0k81-dwarf-fortress-env-0.47.05.drv' failed to build
error: 1 dependencies of derivation '/nix/store/asf6yvapqm0595krz22sr902d83q5fxa-dwarf-fortress-init.in.drv' failed to build
error: 1 dependencies of derivation '/nix/store/08lkmvn0wr9b7bgngbdqyrdxlzn5y086-dwarf-fortress-0.47.05.drv' failed to build
error: 1 dependencies of derivation '/nix/store/grcdlc1aqmlvpxayay7x305zly5q99ib-dwarf-fortress-full.drv' failed to build
error: 1 dependencies of derivation '/nix/store/brp10m1k02fjgf258dfl10y852b9h1g9-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/njvhvrbr6zffrmlxdgjsbmdp07f8djxi-home-manager-generation.drv' failed to build
```

I tried prefetching the source with `nix-prefetch-github --fetch-submodules --verbose --rev 0.47.05-r8 DFHack dfhack` to no effect.

```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.0-503.15.1.el9_5.x86_64, Red Hat Enterprise Linux, 9.5 (Plow), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.3`
 - nixpkgs: `/home/figne/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/409848
