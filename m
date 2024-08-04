From: "spencerpogo" <spencerpogo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ida-free: add openssl dependency to libida64
Date: Sun, 04 Aug 2024 00:43:04 +0000
Message-ID: <331654.c2267219622@nixpkgs.nixlore.dev>
In-Reply-To: <331654@nixpkgs.nixlore.dev>
References: <331654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331654#issuecomment-2267219622
X-GitHub-Login: spencerpogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on the output of `ltrace`, we can make the educated guess that the call to `dlopen()` comes from `libida64.so`. Checking the `RUNPATH` of this binary indeed shows that only `gcc` is in its `RUNPATH`, which matches the strace output:
```console
$ objdump -x "$(NIXPKGS_ALLOW_UNFREE=1 nix-build --no-out-link '<nixpkgs>' -A ida-free)"/lib/libida64.so | grep 'R.*PATH'
  RUNPATH              /nix/store/c6r62m84hywf4i6qq1h28f13zv38yqyp-gcc-13.3.0-lib/lib:/nix/store/7gzzk927as120sja4mwqcn28jv08q6s6-gcc-13.3.0-libgcc/lib
```
So maybe the solution is really to edit the `RUNPATH` of this helper library instead.
