From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.cryptography: 41.0.7 -> 42.0.2
Date: Thu, 08 Feb 2024 10:14:01 +0000
Message-ID: <285847.c1933755382@nixpkgs.nixlore.dev>
In-Reply-To: <285847@nixpkgs.nixlore.dev>
References: <285847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285847#issuecomment-1933755382
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On i686
```
    def large_mmap():
>       return mmap.mmap(-1, 2**32, prot=mmap.PROT_READ)
E       OverflowError: Python int too large to convert to C ssize_t

tests/hazmat/primitives/test_aead.py:41: OverflowError
```
(e.g. "64-bit" [`lutris`](https://hydra.nixos.org/build/248903909/nixlog/1/tail) has this in build-time closure)
