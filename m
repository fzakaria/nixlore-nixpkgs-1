From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: coreutils
Date: Fri, 12 Apr 2024 21:22:10 +0000
Message-ID: <303680.c2052548608@nixpkgs.nixlore.dev>
In-Reply-To: <303680@nixpkgs.nixlore.dev>
References: <303680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303680#issuecomment-2052548608
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like a "known issue" without a solution with cephfs and that test:
https://lists.gnu.org/archive/html/bug-coreutils/2022-01/msg00003.html

If you can use default `/nix` path for store instead of:
```
store = local?store=/ref/djslab/software/nix/store&state=/ref/djslab/software/nix/state&log=/scratch/djslab/nix/log
```
you won't have to build it yourself as it should be fetched from cache.nixos.org instead.
