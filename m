From: "AidanRB" <AidanRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: immich
Date: Sat, 04 Jan 2025 19:11:32 +0000
Message-ID: <370622.c2571386334@nixpkgs.nixlore.dev>
In-Reply-To: <370622@nixpkgs.nixlore.dev>
References: <370622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370622#issuecomment-2571386334
X-GitHub-Login: AidanRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran another build, there seems to be a new problem. After building for around ten minutes, it exits with this:
```
make[2]: Leaving directory '/build/postgresql-14.15/contrib/test_decoding'
make[1]: Leaving directory '/build/postgresql-14.15/contrib'
installCheckPhase completed in 1 minutes 37 seconds
error: derivation contains an illegal reference specifier 'man'
error: 1 dependencies of derivation '/nix/store/hd1lvmlw469p5b3710483q6dxny9ffsw-postgresql-and-plugins-14.15.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bcmv0p9wpfv9nigm3rwnqg61d4id4r8c-postgresql-configfile-check.drv' failed to build
error: 1 dependencies of derivation '/nix/store/29m9dzcsnzda86v5z8wpkp5p6njgfrbh-unit-immich-server.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jhyrsvrslzr03xx8kxgpk4430s0h102k-unit-postgresql.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xaj66qc7af9775z6zphfywhlcd476g45-nixos-system-base-25.05beta732261.6df24922a140.drv' failed to build
```
This looks like #369366 , so now I'm waiting for [that fix to merge](https://nixpkgs-tracker.ocfox.me/?pr=368091). I'm not sure if the original issue is fixed or if it will happen again after this is merged.
