From: "mildsunrise" <mildsunrise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: stop passing --with-ld when cross compiling
Date: Sun, 04 May 2025 21:39:32 +0000
Message-ID: <400734.c2849455073@nixpkgs.nixlore.dev>
In-Reply-To: <400734@nixpkgs.nixlore.dev>
References: <400734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400734#issuecomment-2849455073
X-GitHub-Login: mildsunrise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm reading the source correctly, [it does add the target](https://github.com/gcc-mirror/gcc/blob/fceb6022798b587c9111d0241aaff72602dcd626/gcc/collect2.cc#L870-L872), but I'm seeing that it only does it (1) for cross-compile builds, (2) not for mold or lld, ~~and (3) only when searching ld, not the other tools~~. Horrible.

In any case, the behavior is the same whether you pass the directory to `-B` or `PATH` or `COMPILER_PATH`, right?
