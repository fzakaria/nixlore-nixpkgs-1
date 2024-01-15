From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.1-25 -> 7.1.1-26
Date: Mon, 15 Jan 2024 12:32:05 +0000
Message-ID: <279687.c1892091463@nixpkgs.nixlore.dev>
In-Reply-To: <279687@nixpkgs.nixlore.dev>
References: <279687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279687#issuecomment-1892091463
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix 2.3 somehow doesn't build

```
    ++ nix-instantiate simple.nix
    warning: you did not specify '--add-root'; the result might be removed by the garbage collector
    + drvPath=/build/nix-test/simple/store/h0sg729hgxwhw676dnhnc92r84zihrsb-simple.drv
    ++ nix-store -q --binding system /build/nix-test/simple/store/h0sg729hgxwhw676dnhnc92r84zihrsb-simple.drv
    + test x86_64-linux = x86_64-linux
    + echo 'derivation is /build/nix-test/simple/store/h0sg729hgxwhw676dnhnc92r84zihrsb-simple.drv'
    derivation is /build/nix-test/simple/store/h0sg729hgxwhw676dnhnc92r84zihrsb-simple.drv
    ++ nix-store -rvv /build/nix-test/simple/store/h0sg729hgxwhw676dnhnc92r84zihrsb-simple.drv
    these derivations will be built:
      /build/nix-test/simple/store/h0sg729hgxwhw676dnhnc92r84zihrsb-simple.drv
    executing builder '/nix/store/g8axh6l9mijm0yls9znbwrnd65yzlvaa-bash-5.2-p21/bin/bash'
    building '/build/nix-test/simple/store/h0sg729hgxwhw676dnhnc92r84zihrsb-simple.drv'...
    PATH=
    warning: you did not specify '--add-root'; the result might be removed by the garbage collector
    + outPath=/build/nix-test/simple/store/hwwdpmsykffwa4ajpgf0hj9zj40sgm2y-simple
    + echo 'output path is /build/nix-test/simple/store/hwwdpmsykffwa4ajpgf0hj9zj40sgm2y-simple'
    output path is /build/nix-test/simple/store/hwwdpmsykffwa4ajpgf0hj9zj40sgm2y-simple
    ++ cat /build/nix-test/simple/store/hwwdpmsykffwa4ajpgf0hj9zj40sgm2y-simple/hello
    + text='Hello World!'
    + test 'Hello World!' '!=' 'Hello World!'
    + nix-store --delete /build/nix-test/simple/store/hwwdpmsykffwa4ajpgf0hj9zj40sgm2y-simple
    finding garbage collector roots...
    deleting '/build/nix-test/simple/store/hwwdpmsykffwa4ajpgf0hj9zj40sgm2y-simple'
    deleting '/build/nix-test/simple/store/trash'
    deleting unused links...
    note: currently hard linking saves -0.00 MiB
    1 store paths deleted, 0.00 MiB freed
    + test -e /build/nix-test/simple/store/hwwdpmsykffwa4ajpgf0hj9zj40sgm2y-simple/hello
    ++ NIX_REMOTE='local?store=/foo&real=/build/nix-test/simple/real-store'
    ++ nix-instantiate --readonly-mode hash-check.nix
    warning: you did not specify '--add-root'; the result might be removed by the garbage collector
    + outPath=/foo/q2ivlzbvpm92vrnbrpjvmj7s7ijd559c-dependencies.drv
    + test /foo/q2ivlzbvpm92vrnbrpjvmj7s7ijd559c-dependencies.drv '!=' /foo/lfy1s6ca46rm5r6w4gg9hc0axiakjcnm-dependencies.drv
    + echo 'hashDerivationModulo appears broken, got /foo/q2ivlzbvpm92vrnbrpjvmj7s7ijd559c-dependencies.drv'
    hashDerivationModulo appears broken, got /foo/q2ivlzbvpm92vrnbrpjvmj7s7ijd559c-dependencies.drv
    + exit 1
```

```
error: builder for '/nix/store/al0c9q2xysmf1p5bg6s6iad2nhhpy5p8-nix-2.3.17.drv' failed with exit code 2;
       last 10 log lines:
       > ran test tests/user-envs.sh... [PASS]
       > ran test tests/check.sh... [PASS]
       > ran test tests/binary-cache.sh... [PASS]
       > ran test tests/gc-runtime.sh... [PASS]
       > ran test tests/remote-store.sh... [PASS]
       > ran test tests/lang.sh... [PASS]
       > ran test tests/fixed.sh... [PASS]
       > ran test tests/gc-auto.sh... [PASS]
       > ran test tests/timeout.sh... [PASS]
       > ran test tests/gc-concurrent.sh... [PASS]
       For full logs, run 'nix log /nix/store/al0c9q2xysmf1p5bg6s6iad2nhhpy5p8-nix-2.3.17.drv'.
```
