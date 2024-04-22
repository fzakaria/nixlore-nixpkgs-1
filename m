From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Mon, 22 Apr 2024 18:18:29 +0000
Message-ID: <298388.rc1575189475@nixpkgs.nixlore.dev>
In-Reply-To: <298388.rc1545510480@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev> <298388.rc1545510480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#discussion_r1575189475
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/rocblas/default.nix b/pkgs/development/rocm-modules/6/rocblas/default.nix

I think the reason for this was that without it `rocblas` is slightly too large for the cache.

```
$ nix build .#rocmPackages.rocblas
$ du -h --apparent-size --max-depth 0 result/
3.1G	result/
```

This is something we could address via https://github.com/NixOS/nixpkgs/pull/305920 or something like https://github.com/NixOS/nixpkgs/pull/299589/commits/e380b5303715016fca18df860d97340345b52aef, but I don't know if we need a solution for the size issue before merging this, since we're not making things worse than they are right now anyways.

I have it on my list to check the sizes of other outputs.
