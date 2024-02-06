From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parcel: use fetchYarnDeps
Date: Tue, 06 Feb 2024 23:38:07 +0000
Message-ID: <285152.c1930950573@nixpkgs.nixlore.dev>
In-Reply-To: <285152@nixpkgs.nixlore.dev>
References: <285152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285152#issuecomment-1930950573
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following files fail to link with `libstdc++.so.6`:

```
results/parcel/lib/node_modules/parcel/node_modules/@lmdb/lmdb-linux-x64/node.napi.glibc.node
results/parcel/lib/node_modules/parcel/node_modules/@lmdb/lmdb-linux-x64/node.abi93.glibc.node
results/parcel/lib/node_modules/parcel/node_modules/@lmdb/lmdb-linux-x64/node.abi115.glibc.node
results/parcel/lib/node_modules/parcel/node_modules/@lmdb/lmdb-linux-x64/node.abi108.glibc.node
results/parcel/lib/node_modules/parcel/node_modules/@msgpackr-extract/msgpackr-extract-linux-x64/node.abi108.glibc.node
results/parcel/lib/node_modules/parcel/node_modules/@msgpackr-extract/msgpackr-extract-linux-x64/node.napi.glibc.node
```

found with `fd --no-ignore --hidden -L . result* --type x -x bash -c '( env -i ldd {} | grep not ) && echo {}' |& grep -v 'not a dynamic executable'`

The fix might be to add `stdenv.cc.cc.lib` to the build inputs
