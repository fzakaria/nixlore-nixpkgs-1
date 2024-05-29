From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expect: Fix compilation on FreeBSD
Date: Wed, 29 May 2024 01:58:28 +0000
Message-ID: <311770.c2136380082@nixpkgs.nixlore.dev>
In-Reply-To: <311770@nixpkgs.nixlore.dev>
References: <311770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311770#issuecomment-2136380082
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, it is _not_ fixed. I must have done a merge with an out of date branch when I was testing previously, but it's really not working now:

```
/nix/store/q4avkpjcp6ka9vqbm3n282zzxyknpyy8-binutils/bin/ld: cannot find -lexpect5454: No such file or directory
```

It's simply linking a file that does not exist and is not scheduled to be built. I really believe that the makefiles are simply busted for freebsd, since from my intensive reverse engineering it just seemed like everything was working as intended.

edit: it is failing in all stdenvs, not just boot-0
