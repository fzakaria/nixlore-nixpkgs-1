From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sysbox: init at 0.6.2
Date: Sat, 19 Oct 2024 22:23:36 +0000
Message-ID: <273241.c2424246716@nixpkgs.nixlore.dev>
In-Reply-To: <273241@nixpkgs.nixlore.dev>
References: <273241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273241#issuecomment-2424246716
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `sysbox` Makefile reads the `DESTDIR` env var to figure out where `make install` should dump the binaries built by other Make targets.

https://github.com/nestybox/sysbox/blob/ad23dca8b4c4a485eb74f63eb9dc704767f79003/Makefile#L77-L82

So likely our builds steps are just:

```
mkdir -p $outdir/bin

# https://github.com/nestybox/sysbox/blob/ad23dca8b4c4a485eb74f63eb9dc704767f79003/Makefile#L214-L215
make sysbox-local

# https://github.com/nestybox/sysbox/blob/ad23dca8b4c4a485eb74f63eb9dc704767f79003/Makefile#L77-L82
export DESTDIR=$outdir/bin

# https://github.com/nestybox/sysbox/blob/ad23dca8b4c4a485eb74f63eb9dc704767f79003/Makefile#L267-L271
make install
```

Need to figure out other native build inputs besides Go and Make.
