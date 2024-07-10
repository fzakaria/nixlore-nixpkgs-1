From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: Fix pkg-config file
Date: Wed, 10 Jul 2024 20:16:30 +0000
Message-ID: <326156.c2221360157@nixpkgs.nixlore.dev>
In-Reply-To: <326156@nixpkgs.nixlore.dev>
References: <326156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326156#issuecomment-2221360157
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Libs.private: -lcrypto -lacl -llzma -lzstd -lbz2 -lz  -L/nix/store/5bhg2zlf8m9j2k5fmphvqhnnbq31m1qr-zlib-static-x86_64-unknown-linux-musl-1.3.1/lib -L/nix/store/d026i8bsh5nml5rd8qvxv8l9gyg3af11-libxml2-static-x86_64-unknown-linux-musl-2.12.7/lib -lxml2 -lm -lz
+Requires.private: zlib liblz4 libzstd liblzma libxml-2.0 libcrypto
```
The differences between these 2 lines are a bit suspicious tho.
* Where is this `libzl4` dependency coming from, it is not linked aginst?
* `libacl` seems to be missing still.
