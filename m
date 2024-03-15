From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: warp-terminal
Date: Fri, 15 Mar 2024 15:21:43 +0000
Message-ID: <295553.c1999896284@nixpkgs.nixlore.dev>
In-Reply-To: <295553@nixpkgs.nixlore.dev>
References: <295553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295553#issuecomment-1999896284
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems like nix-prefetch-url is uncompressing the file and then calculating the hash, which is wrong.

```console
$ nix-prefetch-url --print-path https://releases.warp.dev/stable/v0.2024.03.12.08.02.stable_01/warp-terminal-v0.2024.03.12.08.02.stable_01-1-x86_64.pkg.tar.zst
0gwji3934p4c0qmfyirjwyg7dy1rhdlyrvj2x2c2xwllpxd89pw9
/nix/store/biisn805rah1s25smdzpcd4hxqm0vpw3-warp-terminal-v0.2024.03.12.08.02.stable_01-1-x86_64.pkg.tar.zst
$ file /nix/store/biisn805rah1s25smdzpcd4hxqm0vpw3-warp-terminal-v0.2024.03.12.08.02.stable_01-1-x86_64.pkg.tar.zst
/nix/store/biisn805rah1s25smdzpcd4hxqm0vpw3-warp-terminal-v0.2024.03.12.08.02.stable_01-1-x86_64.pkg.tar.zst: POSIX tar archive
$  sha256sum /nix/store/biisn805rah1s25smdzpcd4hxqm0vpw3-warp-terminal-v0.2024.03.12.08.02.stable_01-1-x86_64.pkg.tar.zst
89df845abf94f22e98e842eeec698339f8769ee73247ef2a068c5c32d288923f
$ nix-hash --to-base32 --type sha256 89df845abf94f22e98e842eeec698339f8769ee73247ef2a068c5c32d288923f 
0gwji3934p4c0qmfyirjwyg7dy1rhdlyrvj2x2c2xwllpxd89pw9
$ nix-hash --to-sri --type sha256 89df845abf94f22e98e842eeec698339f8769ee73247ef2a068c5c32d288923f
sha256-id+EWr+U8i6Y6ELu7GmDOfh2nucyR+8qBoxcMtKIkj8=
```

contrasted with just using fetchurl which  isn't decompressing the file.

```
$ nix-build --expr 'with import ./.{}; fetchurl { url = "https://releases.warp.dev/stable/v0.2024.03.12.08.02.stable_01/warp-terminal-v0.2024.03.12.08.02.stable_01-1-x86_64.pkg.tar.zst"; }'
...
error: hash mismatch in fixed-output derivation '/nix/store/rwy0v85qq0gsvlg6762jsly6lk61m879-warp-terminal-v0.2024.03.12.08.02.stable_01-1-x86_64.pkg.tar.zst.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-9reFBIu32TzxE46c3PBVzkZYaMV4HVDASvTAVQltYN0=
$ nix-build --expr 'with import ./.{}; fetchurl { url = "https://releases.warp.dev/stable/v0.2024.03.12.08.02.stable_01/warp-terminal-v0.2024.03.12.08.02.stable_01-1-x86_64.pkg.tar.zst"; hash = "sha256-9reFBIu32TzxE46c3PBVzkZYaMV4HVDASvTAVQltYN0="; }
/nix/store/apal6zrbwrmrvc677w4i60ks7p2n40xg-warp-terminal-v0.2024.03.12.08.02.stable_01-1-x86_64.pkg.tar.zst
$ file /nix/store/apal6zrbwrmrvc677w4i60ks7p2n40xg-warp-terminal-v0.2024.03.12.08.02.stable_01-1-x86_64.pkg.tar.zst
/nix/store/apal6zrbwrmrvc677w4i60ks7p2n40xg-warp-terminal-v0.2024.03.12.08.02.stable_01-1-x86_64.pkg.tar.zst: Zstandard compressed data (v0.8+), Dictionary ID: None
```

messing around it seems like when the server sends `content-encoding: gzip` nix-prefetch-url decompresses but when it is not sent, it doesn't. which seems weird.
