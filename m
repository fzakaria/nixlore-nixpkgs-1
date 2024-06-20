From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv/freebsd: revive
Date: Thu, 20 Jun 2024 07:38:39 +0000
Message-ID: <311795.c2180020181@nixpkgs.nixlore.dev>
In-Reply-To: <311795@nixpkgs.nixlore.dev>
References: <311795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311795#issuecomment-2180020181
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> notable: my freebsd nix doesn't seem to have xz or even gz support so I left it uncompressed. it's about 1.2GiB rn, but with #321150 it'll be probably around 1.0GiB

`nix/fetchurl.nix` should handle nar.xz. can try the command bellow. the url can be a `file://` on darwin but not linux.
```bash
nix-build -E - <<NIX
import <nix/fetchurl.nix> {
    url = "http://tarballs.nixos.org/stdenv/x86_64-apple-darwin/d03a4482228d4d6dbd2d4b425b6dfcd49ebe765f/unpack.nar.xz";
    hash = "sha256-93GK8LjjgUBknxsylfGVr0DG4AbWVIQEIWrwxhDW07k=";
    name = "unpack";
    unpack = true;
}
NIX
```
the darwin bootstrap tools are 46M compressed, 257 uncompressed. llvm takes up a ton of space. you can probably remove all of the `.a` files from llvm except for some in `compiler-rt` to trim things down. having `atime` enabled on your filesystem and then using `find /nix/store/expanded/nar -anewer reference` and running a bootstrap can show what needs to be trimmed.

can you use `$ORIGIN` in RPATH or some permutation `$ORIGIN/../lib` or `$ORIGIN/./` and update the shared objects before dumping them into a nar? it would prevent having 2 copies of the expanded nar -- 1 with bad RPATHS and the other with fixed RPATHS.
