From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php-pdlib-1.1.0/lib/php/extensions/pdlib.so: undefined symbol: cblas_strsm when nextcloud-occ is used
Date: Tue, 11 Jun 2024 06:38:56 +0000
Message-ID: <318913.c2159911500@nixpkgs.nixlore.dev>
In-Reply-To: <318913@nixpkgs.nixlore.dev>
References: <318913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318913#issuecomment-2159911500
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been debugging this... but I don't think the issue comes from Nix.

```
❯ nix build --expr '(builtins.getFlake "/home/pol/Code/NixOS/nixpkgs").legacyPackages.${builtins.currentSystem}.php83.extensions.pdlib' --impure -L
❯ ll
.rw-r--r--  37k pol 11 jun 08:10 CONTRIBUTING.md
.rw-r--r-- 1,1k pol 11 jun 08:06 COPYING
.rw-r--r--  971 pol 12 mar 10:38 default.nix
drwxr-xr-x    - pol 11 jun 08:10 doc
.rw-r--r-- 4,6k pol 11 jun 08:10 flake.nix
drwxr-xr-x    - pol 11 jun 08:10 lib
drwxr-xr-x    - pol 11 jun 08:10 maintainers
drwxr-xr-x    - pol 11 jun 08:10 nixos
drwxr-xr-x    - pol 11 jun 08:10 pkgs
.rw-r--r-- 5,3k pol 11 jun 08:06 README.md
lrwxrwxrwx    - pol 11 jun 08:36 result -> /nix/store/kql6nif5wycy7p73flw2ziy1c21bw227-php-pdlib-1.1.0
❯ ldd ./result/lib/php/extensions/pdlib.so 
        linux-vdso.so.1 (0x00007f5ab2908000)
        libstdc++.so.6 => /nix/store/xvzz97yk73hw03v5dhhz3j47ggwf1yq1-gcc-13.2.0-lib/lib/../lib64/libstdc++.so.6 (0x00007f5ab2400000)
        libm.so.6 => /nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libm.so.6 (0x00007f5ab2663000)
        libc.so.6 => /nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libc.so.6 (0x00007f5ab2213000)
        libgcc_s.so.1 => /nix/store/xvzz97yk73hw03v5dhhz3j47ggwf1yq1-gcc-13.2.0-lib/lib/../lib64/libgcc_s.so.1 (0x00007f5ab21ee000)
        /nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib64/ld-linux-x86-64.so.2 (0x00007f5ab290a000)
❯
```
