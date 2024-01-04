From: "shard77" <shard77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalpel: init at 2.1
Date: Thu, 04 Jan 2024 22:25:24 +0000
Message-ID: <278750.c1877842340@nixpkgs.nixlore.dev>
In-Reply-To: <278750@nixpkgs.nixlore.dev>
References: <278750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278750#issuecomment-1877842340
X-GitHub-Login: shard77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres applied your changes, thank you. I am currently trying to make a patch since `autoreconfHook` throws me some errors:
```
Makefile.am: installing './depcomp'
Makefile.am:3: warning: 'LDFLAGS' is a user variable, you should not override it;
Makefile.am:3: use 'AM_LDFLAGS' instead
src/Makefile.am:3: warning: 'LDFLAGS' is a user variable, you should not override it;
src/Makefile.am:3: use 'AM_LDFLAGS' instead
autoreconf: error: automake failed with exit status: 1
```
In this case, would it be better to rollback and use `autoconf` and `automake` instead of `autoreconfHook`, or just provide a patch? Still trying to localize the issue, it doesn't seem like the warnings are the source of the error. And also, if I provide a patch for the `Makefile.am`, should I proceed with using `patches = [ ];` or just use text substitution in `postPatch` ?
