From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Tue, 13 May 2025 19:01:13 +0000
Message-ID: <406800.c2877638709@nixpkgs.nixlore.dev>
In-Reply-To: <406800@nixpkgs.nixlore.dev>
References: <406800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406800#issuecomment-2877638709
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this the build in question? https://hydra.nixos.org/build/296940639

As far as I can tell this is a duplicate of #406306, since the commit merged to fix that was only merged 11 hours ago.

d89fc19 is an ancestor of 6240366634353a3c11b81bc05163b7c79f073ab0, which means Hydra has not caught up yet.
[Next hydra cycle](https://hydra.nixos.org/build/297062161) should be fixed.

more info
Diffing the merged commit (which works) and the commit mentioned here also shows that arrow 20.0.0 is used:
```bash
nix-diff $(nix eval --raw github:NixOS/nixpkgs/6240366634353a3c11b81bc05163b7c79f073ab0#libceph.drvPath) $(nix eval --raw  github:NixOS/nixpkgs/d89fc19#libceph.drvPath)
```
And one can confirm the ancestor relationship too:
```bash
git log 6240366634353a3c11b81bc05163b7c79f073ab0 | grep -q "^commit d89fc19"
```
