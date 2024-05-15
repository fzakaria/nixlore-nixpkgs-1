From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-repart broken when emulating aarch64
Date: Wed, 15 May 2024 16:59:39 +0000
Message-ID: <311978.c2113036399@nixpkgs.nixlore.dev>
In-Reply-To: <311978@nixpkgs.nixlore.dev>
References: <311978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311978#issuecomment-2113036399
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, the problematic command is 
```
unshare --map-root-user fakeroot systemd-repart --architecture=arm64 image.raw
```

here is the strace:

https://gist.github.com/danielbarter/a44e575d73c77fbd7a91dd88af30e4f2.

Seems like
```
unshare(CLONE_NEWUSER)                  = -1 EINVAL (Invalid argument)
```
is the offending system call
