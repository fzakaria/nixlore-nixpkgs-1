From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wannier90: fix broken
Date: Mon, 07 Jul 2025 10:08:58 +0000
Message-ID: <423048.c3044307415@nixpkgs.nixlore.dev>
In-Reply-To: <423048@nixpkgs.nixlore.dev>
References: <423048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423048#issuecomment-3044307415
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm interesting, I can build your branch just fine:
```nix
$ nom build github:appleprincess/nixpkgs/fix-wannier90#wannier90 -L
wannier90> All done. 57 out of 57 tests passed.
wannier90> checkPhase completed in 1 minutes 12 seconds
wannier90> Running phase: installPhase
wannier90> install flags: -j24 SHELL=/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash PREFIX=/nix/store/i847ny6h5zsvl4a7jhfcg9l3nz3zminy-wannier90-3.1.0 install
wannier90> (cd ./src/obj && make -f ../Makefile.2 serialobjs)
wannier90> (cd ./src/objp && make -f ../Makefile.2 post)
wannier90> make[1]: Entering directory '/build/source/src/obj'
wannier90> make[1]: Nothing to be done for 'serialobjs'.
wannier90> make[1]: Leaving directory '/build/source/src/obj'
wannier90> (cd ./src/obj && make -f ../Makefile.2 wannier)
wannier90> make[1]: Entering directory '/build/source/src/obj'
wannier90> make[1]: Nothing to be done for 'wannier'.
wannier90> make[1]: Leaving directory '/build/source/src/obj'
wannier90> make[1]: Entering directory '/build/source/src/objp'
wannier90> make[1]: Nothing to be done for 'post'.
wannier90> make[1]: Leaving directory '/build/source/src/objp'
wannier90> install -d /nix/store/i847ny6h5zsvl4a7jhfcg9l3nz3zminy-wannier90-3.1.0/bin/
wannier90> for x in wannier90.x postw90.x w90chk2chk.x w90spn2spn.x ; do \
wannier90>      if [ -f "$x" ]; then install -m755 "$x" "/nix/store/i847ny6h5zsvl4a7jhfcg9l3nz3zminy-wannier90-3.1.0/bin/$x"; fi; \
wannier90> done
wannier90> if [ -f "utility/w90pov/w90pov" ]; then install -m755 "utility/w90pov/w90pov" "/nix/store/i847ny6h5zsvl4a7jhfcg9l3nz3zminy-wannier90-3.1.0/bin/w90pov"; fi;
wannier90> if [ -f "utility/w90vdw/w90vdw.x" ]; then install -m755 "utility/w90vdw/w90vdw.x" "/nix/store/i847ny6h5zsvl4a7jhfcg9l3nz3zminy-wannier90-3.1.0/bin/w90vdw.x"; fi;
wannier90> install -d /nix/store/i847ny6h5zsvl4a7jhfcg9l3nz3zminy-wannier90-3.1.0/lib/
wannier90> if [ -f "libwannier.a" ]; then install -m644 "libwannier.a" "/nix/store/i847ny6h5zsvl4a7jhfcg9l3nz3zminy-wannier90-3.1.0/lib/libwannier.a"; fi;
wannier90> Running phase: fixupPhase
wannier90> shrinking RPATHs of ELF executables and libraries in /nix/store/i847ny6h5zsvl4a7jhfcg9l3nz3zminy-wannier90-3.1.0
wannier90> shrinking /nix/store/i847ny6h5zsvl4a7jhfcg9l3nz3zminy-wannier90-3.1.0/lib/libwannier.so
wannier90> shrinking /nix/store/i847ny6h5zsvl4a7jhfcg9l3nz3zminy-wannier90-3.1.0/bin/w90chk2chk.x
wannier90> shrinking /nix/store/i847ny6h5zsvl4a7jhfcg9l3nz3zminy-wannier90-3.1.0/bin/wannier90.x
wannier90> shrinking /nix/store/i847ny6h5zsvl4a7jhfcg9l3nz3zminy-wannier90-3.1.0/bin/w90spn2spn.x
wannier90> shrinking /nix/store/i847ny6h5zsvl4a7jhfcg9l3nz3zminy-wannier90-3.1.0/bin/postw90.x
wannier90> shrinking /nix/store/i847ny6h5zsvl4a7jhfcg9l3nz3zminy-wannier90-3.1.0/bin/w90vdw.x
wannier90> shrinking /nix/store/i847ny6h5zsvl4a7jhfcg9l3nz3zminy-wannier90-3.1.0/bin/w90pov
wannier90> checking for references to /build/ in /nix/store/i847ny6h5zsvl4a7jhfcg9l3nz3zminy-wannier90-3.1.0...
wannier90> patching script interpreter paths in /nix/store/i847ny6h5zsvl4a7jhfcg9l3nz3zminy-wannier90-3.1.0
wannier90> stripping (with command strip and flags -S -p) in  /nix/store/i847ny6h5zsvl4a7jhfcg9l3nz3zminy-wannier90-3.1.0/lib /nix/store/i847ny6h5zsvl4a7jhfcg9l3nz3zminy-wannier90-3.1.0/bin

```

With the amount of changes in the mentioned upstream PR, we could alternatively just update to their latest master, though :smile:
