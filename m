From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ed: 1.19 -> 1.20
Date: Sun, 21 Jan 2024 21:26:45 +0000
Message-ID: <282527.c1902768932@nixpkgs.nixlore.dev>
In-Reply-To: <282527@nixpkgs.nixlore.dev>
References: <282527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282527#issuecomment-1902768932
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

eval failed as:

```
building '/nix/store/zhmmgn0dw2mm8s985srdl6b95yxm131h-ed-1.20.tar.lz.drv'...
error: hash mismatch in fixed-output derivation '/nix/store/zhmmgn0dw2mm8s985srdl6b95yxm131h-ed-1.20.tar.lz.drv':
         specified: sha256-pXJJG5p5hUZRiAmF0w3DaI7Z2qLCBP1JNYAuJQ//fAE=
            got:    sha256-xgMN7+auFy8Wh5Btc1QFTHWmqRMK8xnU5zxQqRlZxaY=
```

Looks like unstream re-compressed the tarball:

```diff
$ diffoscope /nix/store/shg4k02xmwxpklajwvjp1va3swb4xrad-ed-1.20.tar.lz /nix/store/a1gfpn66fykb6hrq9n79l6zp4ab0khka-ed-1.20.tar.lz
--- /nix/store/shg4k02xmwxpklajwvjp1va3swb4xrad-ed-1.20.tar.lz
+++ /nix/store/a1gfpn66fykb6hrq9n79l6zp4ab0khka-ed-1.20.tar.lz
├── filetype from file(1)
│ @@ -1 +1 @@
│ -POSIX tar archive
│ +lzip compressed data, version: 1
├── filetype from diffoscope
│ @@ -1 +1 @@
│ -TarFile
│ +LzipFile
```

Updated the hash.
