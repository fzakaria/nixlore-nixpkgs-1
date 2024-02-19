From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: steam-run
Date: Mon, 19 Feb 2024 18:14:55 +0000
Message-ID: <289232.c1952979053@nixpkgs.nixlore.dev>
In-Reply-To: <289232@nixpkgs.nixlore.dev>
References: <289232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289232#issuecomment-1952979053
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try to post which exact `<nixpkgs>` you are trying to run it from and whether you are using overlays on top ?
Considering you are building `qtbase` from source and not getting it from cache it doesn't seem like one of the default configurations/channels.

`steam-run` from commit that is listed in your `nix-info` (c68a9fc85c2c) seems to build fine and produces different store hash:
```bash
nix build github:nixos/nixpkgs/c68a9fc85c2c#steam-run --impure

ll ./result
# ./result -> /nix/store/qcwkd0y9fi2mjcg4g1gnjfsnlv7dz1k6-steam-run

nix path-info ./result --derivation
# /nix/store/7sdqibf7sbjnah9r09czxxd5q2a0ggmg-steam-run.drv
```
Same for `qtbase`:
```bash
nix build github:nixos/nixpkgs/c68a9fc85c2c#libsForQt5.qt5.qtbase.out

ll ./result
# ./result -> /nix/store/sprhzajqax652wgfwk490gap1ghp73jw-qtbase-5.15.12

nix path-info ./result-bin --derivation
# /nix/store/ks8bmsm5ch9yvglvhwc9gzpkf0a4bhwi-qtbase-5.15.12.drv
```
No build fails on `qtbase` with version `5.15.12` on either `nixos-23.11` or `nixos-unstable` from hydra:
https://hydra.nixos.org/job/nixos/release-23.11/nixpkgs.libsForQt5.qt5.qtbase.x86_64-linux
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.libsForQt5.qt5.qtbase.x86_64-linux
