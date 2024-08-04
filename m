From: "spencerpogo" <spencerpogo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ida-free: add openssl dependency to libida64
Date: Sun, 04 Aug 2024 00:52:10 +0000
Message-ID: <331654.c2267222629@nixpkgs.nixlore.dev>
In-Reply-To: <331654@nixpkgs.nixlore.dev>
References: <331654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331654#issuecomment-2267222629
X-GitHub-Login: spencerpogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually used the wrong path in that last comment, the version copied into `$out/lib` is not the relevant one, it's the one created by the installer in `$out/opt`. 

```console
$ grep libida /proc/"$(pgrep ida64)"/maps
7f5d23200000-7f5d236be000 r-xp 00000000 fe:02 1868721                    /nix/store/rdv8is127viw7jd6vfbdrz4zj0s656d5-ida-free-8.4.240320/opt/libida64.so
7f5d236be000-7f5d238bd000 ---p 004be000 fe:02 1868721                    /nix/store/rdv8is127viw7jd6vfbdrz4zj0s656d5-ida-free-8.4.240320/opt/libida64.so
7f5d238bd000-7f5d238cd000 r--p 004bd000 fe:02 1868721                    /nix/store/rdv8is127viw7jd6vfbdrz4zj0s656d5-ida-free-8.4.240320/opt/libida64.so
7f5d238cd000-7f5d238d6000 rw-p 004cd000 fe:02 1868721                    /nix/store/rdv8is127viw7jd6vfbdrz4zj0s656d5-ida-free-8.4.240320/opt/libida64.so
7f5d238e2000-7f5d238ee000 rw-p 004d7000 fe:02 1868721                    /nix/store/rdv8is127viw7jd6vfbdrz4zj0s656d5-ida-free-8.4.240320/opt/libida64.so
```
