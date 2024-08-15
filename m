From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] vencord: 1.9.5 -> 1.10.1
Date: Thu, 15 Aug 2024 07:57:49 +0000
Message-ID: <332423.c2290845575@nixpkgs.nixlore.dev>
In-Reply-To: <332423@nixpkgs.nixlore.dev>
References: <332423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332423#issuecomment-2290845575
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I got a hash mismatch building this on `x86_64-linux`.
> 
> ```
> error: hash mismatch in fixed-output derivation '/nix/store/n06k5gfwlkxfgwg2zal0xqlibgax94js-source.drv':
>          specified: sha256-Xu93mSMF+DVAc90ma4cOM7bJSb2wOpRfm6w5pCGl+oQ=
>             got:    sha256-RhczE44qTWpB1rzAKk5m/rEfhFNu7aXIzfKXpTxzO+o=
> ```

That's interesting. I just tried to build it again and it worked? In my case the derivation is also different though: `/nix/store/s9lpvblksfqs3q6dbfrm8brjjddwv0h9-source.drv`

Build log:

```
source> sourcing setup hook '/nix/store/dv5vgsw8naxnkcc88x78vprbnn1pp44y-patchelf-0.15.0/nix-support/setup-hook'
source> sourcing setup hook '/nix/store/i4iynx9axbq23sd0gyrc5wdb46zz6z8l-update-autotools-gnu-config-scripts-hook/nix-support/setup-hook'
source> sourcing setup hook '/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh'
source> sourcing setup hook '/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh'
source> sourcing setup hook '/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh'
source> sourcing setup hook '/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh'
source> sourcing setup hook '/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh'
source> sourcing setup hook '/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh'
source> sourcing setup hook '/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh'
source> sourcing setup hook '/nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh'
source> sourcing setup hook '/nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh'
source> sourcing setup hook '/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh'
source> sourcing setup hook '/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh'
source> sourcing setup hook '/nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh'
source> sourcing setup hook '/nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh'
source> exporting https://github.com/Vendicated/Vencord.git (rev v1.9.7) into /nix/store/967mcz7dgqmmgdds8n5kwblj8fkgbrkm-source
source> Initialized empty Git repository in /nix/store/967mcz7dgqmmgdds8n5kwblj8fkgbrkm-source/.git/
copying path '/nix/store/63g12hfzq40msw1vfdzpfcg9bp42gwir-pnpm-config-hook' from 'https://cache.nixos.org'...
source> remote: Enumerating objects: 824, done.
source> remote: Counting objects: 100% (824/824), done.
source> remote: Compressing objects: 100% (709/709), done.
source> remote: Total 824 (delta 117), reused 371 (delta 14), pack-reused 0 (from 0)
source> Receiving objects: 100% (824/824), 776.67 KiB | 6.64 MiB/s, done.
source> Resolving deltas: 100% (117/117), done.
source> From https://github.com/Vendicated/Vencord
source>  * tag               v1.9.7     -> FETCH_HEAD
source> Switched to a new branch 'fetchgit'
source> Enumerating objects: 824, done.
source> Counting objects: 100% (824/824), done.
source> Compressing objects: 100% (723/723), done.
source> Writing objects: 100% (824/824), done.
source> Total 824 (delta 118), reused 703 (delta 0), pack-reused 0 (from 0)
source> Enumerating objects: 824, done.
source> Nothing new to pack.
```
