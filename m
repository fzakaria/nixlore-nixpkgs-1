From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ejabberd:_24.12_=E2=86=92_25.03?=
Date: Fri, 04 Apr 2025 08:09:27 +0000
Message-ID: <394082.c2777887623@nixpkgs.nixlore.dev>
In-Reply-To: <394082@nixpkgs.nixlore.dev>
References: <394082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394082#issuecomment-2777887623
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ git branch --show-current
ejabberd-25_03
$ git rev-parse HEAD
4c62c92dc3bea96dd14798ce06bf0f952c01df7e
$ uname -srvm
Linux 6.12.21 #1-NixOS SMP PREEMPT_DYNAMIC Fri Mar 28 21:03:33 UTC 2025 x86_64
$ nix-build --arg overlays '[ (final: prev: { ejabberd = prev.ejabberd.override { withMysql = true; withPgsql = true; withSip = true; }; }) ]' -A ejabberd
/nix/store/zpvckwbcr3hrq15nh36k668xs0w9lh3r-ejabberd-25.03
$ nix-build -A nixosTests.movim.ejabberd-h2o
/nix/store/wc9y3xxy21irmk1q8p1mdn92j69n31kv-vm-test-run-movim-ejabberd-h2o
```
