From: "CherryKitten" <CherryKitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] john: 1.9.0-Jumbo-1 -> rolling-2404
Date: Fri, 14 Jun 2024 08:37:30 +0000
Message-ID: <318620.c2167539823@nixpkgs.nixlore.dev>
In-Reply-To: <318620@nixpkgs.nixlore.dev>
References: <318620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318620#issuecomment-2167539823
X-GitHub-Login: CherryKitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, it fixed the config problem error, but I still have a `yescrypt` problem. Could you test it on your machine ? Running john on this hash `root:$y$j9T$AjVXCCcjJ6jTodR8BwlPf.$4NeBwxOq4X0/0nCh3nrIBmwEEHJ6/kDU45031VFCWc2` (it comes from HackMyVM)
> 
> It seams that even with `libxcrypt` present (at least I see it listed in `ldd`), it doesn't detect that the system supports `yescrypt`. Browsed a bit the sources, I thought it could come from https://github.com/openwall/john/blob/6be5461b67951290f707021b93b34ea4168fa9e2/src/c3_fmt.c#L341, OpenMP calling the `crypt_r` function, which apparently is at the collision between `unistd` and `libxcrypt` (as explained here: https://github.com/besser82/libxcrypt/blob/72f75aa370ae96ccd2cc44ea3cf4182d8679ffbe/lib/crypt-port.h#L53) But maybe I got it all wrong, not really sure what I'm reading tbh.
> 
> Tell me if that's the for another issue, or if we can try to tackle this here before merging the update ?

yeah, i'm getting the same problem and also can't figure out a solution right now, sorry :/

Maybe since this was broken before already, it'd make sense to merge the update, since that fixes various other issues, and then keep focussing on the yescrypt problem seperately in a new issue
