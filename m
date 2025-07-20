From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Workaround gnuabielfv{1,2} support deficiency on Clang
Date: Sun, 20 Jul 2025 13:21:30 +0000
Message-ID: <297425.c3094516958@nixpkgs.nixlore.dev>
In-Reply-To: <297425@nixpkgs.nixlore.dev>
References: <297425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297425#issuecomment-3094516958
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reviving this, as it is still necessary for both ABI versions.

Support for understanding such triplets in Clang has since gotten worse:

```
puna@HC /d/shm> /nix/store/igsdrfi994cn9bhrw1vhpwminw3la8ri-clang-wrapper-19.1.7/bin/clang -target powerpc64-unknown-linux-gnuabielfv1 -mabi=elfv1 bla.c -o bla
clang: error: version 'abielfv1' in target triple 'powerpc64-unknown-linux-gnuabielfv1' is invalid
```

So in addition to passing the ABI via `-mabi`, we need to simplify `gnuabielfv*` in the target triplet to just `gnu`.
