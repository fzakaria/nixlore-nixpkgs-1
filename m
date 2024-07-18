From: "jrobsonchase" <jrobsonchase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [vcpkg] Binaries compiled using vcpkg cannot be ran since libstdc++ is not found
Date: Thu, 18 Jul 2024 19:41:38 +0000
Message-ID: <317553.c2237398251@nixpkgs.nixlore.dev>
In-Reply-To: <317553@nixpkgs.nixlore.dev>
References: <317553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317553#issuecomment-2237398251
X-GitHub-Login: jrobsonchase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also seeing this happen with a crate2nix-built project after a ~~nixpkgs bump from cf8cc1201be8bc71b7cbbbdaf349b22f4f99c7ae to b2852eb9365c6de48ffb0dc2c9562591f652242a~~ `fenix` bump. Seems that previously, libstdc++ and libgcc_s were resolved as `libstdc++.so.6 => /nix/store/f1ii69v7p27z1r5zybmlbld3bdzm6a5f-gcc-13.2.0-lib/lib/libstdc++.so.6 (0x00007fcb23600000)` and `libgcc_s.so.1 => /nix/store/f1ii69v7p27z1r5zybmlbld3bdzm6a5f-gcc-13.2.0-lib/lib/libgcc_s.so.1 (0x00007fcb2415c000)`, but now libgcc_s is `libgcc_s.so.1 => /nix/store/5k2fkrnnp9w7kjvf7s0ancb5rlnml100-xgcc-13.3.0-libgcc/lib/libgcc_s.so.1 (0x00007f5fb3bdb000)` while libstdc++ isn't found.
