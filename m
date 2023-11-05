From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DaVinci Resolve unstable (v18.5.1) - `GLIBC_2.2.5' not found
Date: Sun, 05 Nov 2023 04:16:27 +0000
Message-ID: <265476.c1793631193@nixpkgs.nixlore.dev>
In-Reply-To: <265476@nixpkgs.nixlore.dev>
References: <265476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265476#issuecomment-1793631193
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
Bisecting: 0 revisions left to test after this (roughly 0 steps)
[a9600ce894573076f4fe9fda4f820c226f50dcd7] build-fhsenv-bubblewrap: remove /usr/lib and /usr/lib32 from LD_LIBRARY_PATH
running 'bash' '-c' 'NIXPKGS_ALLOW_UNFREE=1 nix build --impure .#davinci-resolve && ./result/bin/davinci-resolve'
/nix/store/ds2ly4cg3splfj57hpcb3ra3zv0zvwlj-davinci-resolve-18.5.1/bin/resolve: /nix/store/ds2ly4cg3splfj57hpcb3ra3zv0zvwlj-davinci-resolve-18.5.1/libs/libcrypto.so.1.1: version `GLIBC_2.2.5' not found (required by /nix/store/ds2ly4cg3splfj57hpcb3ra3zv0zvwlj-davinci-resolve-18.5.1/libs/libaprutil-1.so.0)
a9600ce894573076f4fe9fda4f820c226f50dcd7 is the first bad commit
commit a9600ce894573076f4fe9fda4f820c226f50dcd7
Author: Luna Nova <git@lunnova.dev>
Date:   Tue Oct 24 07:13:33 2023 -0700

    build-fhsenv-bubblewrap: remove /usr/lib and /usr/lib32 from LD_LIBRARY_PATH

    See https://github.com/NixOS/nixpkgs/issues/262775

 pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
bisect found first bad commit
```
https://github.com/NixOS/nixpkgs/pull/263201

If you are looking to run Davinci right now this should do:
```
NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:nixos/nixpkgs/14f2ba715dc95b85716dabbf192327d7a031522f#davinci-resolve
```
Ill update here on my progress on the issue though and link relevant PRs
