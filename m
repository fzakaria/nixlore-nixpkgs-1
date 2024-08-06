From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-chrome: 127.0.6533.89 -> 127.0.6533.100, add darwin support
Date: Tue, 06 Aug 2024 12:53:39 +0000
Message-ID: <332229.c2271221769@nixpkgs.nixlore.dev>
In-Reply-To: <332229@nixpkgs.nixlore.dev>
References: <332229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332229#issuecomment-2271221769
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the update-script seems fine to me now:

```
❯ nix-shell maintainers/scripts/update.nix --argstr package google-chrome
this derivation will be built:
  /nix/store/gfsc1r8h09psmgp6m4h5m23dczzh5412-packages.json.drv
these 7 paths will be fetched (8.44 MiB download, 41.84 MiB unpacked):
  /nix/store/p5441mp6wwpdh65qamaixvd092cwr45h-bash-interactive-5.2p26
  /nix/store/dbcw19dshdwnxdv5q2g6wldj6syyvq7l-glibc-2.39-52
  /nix/store/psfazaip7ywf3vzxfd6ngjn9zwmla7gl-libidn2-2.3.7
  /nix/store/n07l5k5kwxd7954wl7xk6v0qwxz536m3-libunistring-1.1
  /nix/store/7ka1d6qli0bci8d1k9b7zw0jrd2s2q1k-ncurses-6.4
  /nix/store/va84gp6s9mk8cyv2k8xmfsai2b33zx7v-readline-8.2p10
  /nix/store/nda0h04bakn2damsd06vkscwi5ds4qjd-xgcc-13.2.0-libgcc
copying path '/nix/store/nda0h04bakn2damsd06vkscwi5ds4qjd-xgcc-13.2.0-libgcc' from 'https://cache.nixos.org'...
building '/nix/store/gfsc1r8h09psmgp6m4h5m23dczzh5412-packages.json.drv'...
copying path '/nix/store/n07l5k5kwxd7954wl7xk6v0qwxz536m3-libunistring-1.1' from 'https://cache.nixos.org'...
sourcing setup hook '/nix/store/dv5vgsw8naxnkcc88x78vprbnn1pp44y-patchelf-0.15.0/nix-support/setup-hook'
sourcing setup hook '/nix/store/i4iynx9axbq23sd0gyrc5wdb46zz6z8l-update-autotools-gnu-config-scripts-hook/nix-support/setup-hook'
sourcing setup hook '/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh'
sourcing setup hook '/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh'
sourcing setup hook '/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh'
sourcing setup hook '/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh'
sourcing setup hook '/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh'
sourcing setup hook '/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh'
sourcing setup hook '/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh'
sourcing setup hook '/nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh'
sourcing setup hook '/nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh'
sourcing setup hook '/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh'
sourcing setup hook '/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh'
sourcing setup hook '/nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh'
sourcing setup hook '/nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh'
copying path '/nix/store/psfazaip7ywf3vzxfd6ngjn9zwmla7gl-libidn2-2.3.7' from 'https://cache.nixos.org'...
copying path '/nix/store/dbcw19dshdwnxdv5q2g6wldj6syyvq7l-glibc-2.39-52' from 'https://cache.nixos.org'...
copying path '/nix/store/7ka1d6qli0bci8d1k9b7zw0jrd2s2q1k-ncurses-6.4' from 'https://cache.nixos.org'...
copying path '/nix/store/va84gp6s9mk8cyv2k8xmfsai2b33zx7v-readline-8.2p10' from 'https://cache.nixos.org'...
copying path '/nix/store/p5441mp6wwpdh65qamaixvd092cwr45h-bash-interactive-5.2p26' from 'https://cache.nixos.org'...

Going to be running update for following packages:
 - google-chrome-127.0.6533.88

Press Enter key to continue...

Running update for:
 - google-chrome-127.0.6533.88: UPDATING ...
 - google-chrome-127.0.6533.88: DONE.

Packages updated!
```

But when I build the package and try to run the result on Linux I get the following:

```
 ~/code/nixpkgs  add-darwin-support-google-chrome                                                                                                                 venv 
❯ nix build .#legacyPackages.x86_64-linux.google-chrome --impure

 ~/code/nixpkgs  add-darwin-support-google-chrome                                                                                                                 venv 
❯ ./result/bin/google-chrome-stable
./result/bin/google-chrome-stable: line 1042: /nix/store/1vgw377741i15sq8z97shln7k62awwks-google-chrome-127.0.6533.88/share/google/chrome/google-chrome: cannot execute: required file not found
```
