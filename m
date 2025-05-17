From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-security: 5.6.1 -> 5.6.2
Date: Sat, 17 May 2025 17:54:32 +0000
Message-ID: <407518.c2888513835@nixpkgs.nixlore.dev>
In-Reply-To: <407518@nixpkgs.nixlore.dev>
References: <407518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407518#issuecomment-2888513835
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you mind looking into making it build with sandbox=relaxed?

~~got the same outPath for `nix-build --option sandbox relaxed -A pgadmin` on `aarch64-darwin`~~
NM. 
Got:
```
core-js mnpm:3.37.0  must be built because it never has been before or the last one failed
mozjpeg mnpm:8.0.0  must be built because it never has been before or the last one failed
optipng-bin mnpm:7.0.1  must be built because it never has been before or the last one failed
ttf2woff2 mnpm:4.0.5  must be built because it never has been before or the last one failed
[...]
mozjpeg mnpm:8.0.0 STDERR  getaddrinfo ENOTFOUND raw.githubusercontent.com
mozjpeg mnpm:8.0.0 STDERR  mozjpeg pre-build test failed
mozjpeg mnpm:8.0.0   STDOUT  compiling from source
mozjpeg mnpm:8.0.0 STDERR  Error: Command failed: /bin/sh -c make -j8
mozjpeg mnpm:8.0.0 STDERR  grep: warning: stray \ before white space
mozjpeg mnpm:8.0.0 STDERR  md5.c:124:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
mozjpeg mnpm:8.0.0 STDERR    124 | MD5Init (context)
mozjpeg mnpm:8.0.0 STDERR        | ^
mozjpeg mnpm:8.0.0 STDERR  md5.c:144:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
mozjpeg mnpm:8.0.0 STDERR    144 | MD5Update (context, in, inputLen)
mozjpeg mnpm:8.0.0 STDERR        | ^
mozjpeg mnpm:8.0.0 STDERR  md5.c:187:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
mozjpeg mnpm:8.0.0 STDERR    187 | MD5Pad (context)
mozjpeg mnpm:8.0.0 STDERR        | ^
mozjpeg mnpm:8.0.0 STDERR  md5.c:211:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
mozjpeg mnpm:8.0.0 STDERR    211 | MD5Final (digest, context)
mozjpeg mnpm:8.0.0 STDERR        | ^
mozjpeg mnpm:8.0.0 STDERR  md5.c:228:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
mozjpeg mnpm:8.0.0 STDERR    228 | MD5Transform (state, block)
mozjpeg mnpm:8.0.0 STDERR        | ^
mozjpeg mnpm:8.0.0 STDERR  5 warnings generated.
mozjpeg mnpm:8.0.0 STDERR  clang: error: no such file or directory: '/usr/local/lib/libpng16.a'
mozjpeg mnpm:8.0.0 STDERR  make[2]: *** [Makefile:1112: cjpeg] Error 1
mozjpeg mnpm:8.0.0 STDERR  make[2]: *** Waiting for unfinished jobs....
mozjpeg mnpm:8.0.0 STDERR  make[1]: *** [Makefile:2216: all-recursive] Error 1
mozjpeg mnpm:8.0.0 STDERR  make: *** [Makefile:920: all] Error 2
mozjpeg mnpm:8.0.0 STDERR  
mozjpeg mnpm:8.0.0 STDERR  make  all-recursive
mozjpeg mnpm:8.0.0 STDERR  make[1]: Entering directory '/private/tmp/nix-build-pgadmin-9.3.drv-0/a354ae84-5d27-4109-be11-ee8bf88dc716'
mozjpeg mnpm:8.0.0 STDERR  Making all in java
mozjpeg mnpm:8.0.0 STDERR  make[2]: Entering directory '/private/tmp/nix-build-pgadmin-9.3.drv-0/a354ae84-5d27-4109-be11-ee8bf88dc716/java'
mozjpeg mnpm:8.0.0 STDERR  echo timestamp > classnoinst.stamp
mozjpeg mnpm:8.0.0 STDERR  make[2]: Leaving directory '/private/tmp/nix-build-pgadmin-9.3.drv-0/a354ae84-5d27-4109-be11-ee8bf88dc716/java'
mozjpeg mnpm:8.0.0 STDERR  Making all in simd
mozjpeg mnpm:8.0.0 STDERR  make[2]: Entering directory '/private/tmp/nix-build-pgadmin-9.3.drv-0/a354ae84-5d27-4109-be11-ee8bf88dc716/simd'
mozjpeg mnpm:8.0.0 STDERR    GEN      jsimdcfg.inc
mozjpeg mnpm:8.0.0 STDERR  make  all-am
mozjpeg mnpm:8.0.0 STDERR  make[3]: Entering directory '/private/tmp/nix-build-pgadmin-9.3.drv-0/a354ae84-5d27-4109-be11-ee8bf88dc716/simd'
mozjpeg mnpm:8.0.0 STDERR    CC       libsimd_la-jsimd_arm64.lo
mozjpeg mnpm:8.0.0 STDERR    CPPAS    jsimd_arm64_neon.lo
mozjpeg mnpm:8.0.0 STDERR    CCLD     libsimd.la
mozjpeg mnpm:8.0.0 STDERR  make[3]: Leaving directory '/private/tmp/nix-build-pgadmin-9.3.drv-0/a354ae84-5d27-4109-be11-ee8bf88dc716/simd'
mozjpeg mnpm:8.0.0 STDERR  make[2]: Leaving directory '/private/tmp/nix-build-pgadmin-9.3.drv-0/a354ae84-5d27-4109-be11-ee8bf88dc716/simd'
mozjpeg mnpm:8.0.0 STDERR  Making all in md5
mozjpeg mnpm:8.0.0 STDERR  make[2]: Entering directory '/private/tmp/nix-build-pgadmin-9.3.drv-0/a354ae84-5d27-4109-be11-ee8bf88dc716/md5'
mozjpeg mnpm:8.0.0 STDERR    CC       md5cmp-md5cmp.o
mozjpeg mnpm:8.0.0 STDERR    CC       md5cmp-md5.o
mozjpeg mnpm:8.0.0 STDERR    CC       md5cmp-md5hl.o
mozjpeg mnpm:8.0.0 STDERR    CCLD     md5cmp
mozjpeg mnpm:8.0.0 STDERR  make[2]: Leaving directory '/private/tmp/nix-build-pgadmin-9.3.drv-0/a354ae84-5d27-4109-be11-ee8bf88dc716/md5'
mozjpeg mnpm:8.0.0 STDERR  make[2]: Entering directory '/private/tmp/nix-build-pgadmin-9.3.drv-0/a354ae84-5d27-4109-be11-ee8bf88dc716'
mozjpeg mnpm:8.0.0 STDERR    CC       cjpeg-cdjpeg.o
[...]
mozjpeg mnpm:8.0.0 STDERR  make[2]: Leaving directory '/private/tmp/nix-build-pgadmin-9.3.drv-0/a354ae84-5d27-4109-be11-ee8bf88dc716'
mozjpeg mnpm:8.0.0 STDERR  make[1]: Leaving directory '/private/tmp/nix-build-pgadmin-9.3.drv-0/a354ae84-5d27-4109-be11-ee8bf88dc716'
mozjpeg mnpm:8.0.0 STDERR  
mozjpeg mnpm:8.0.0 STDERR      at /private/tmp/nix-build-pgadmin-9.3.drv-0/source/web/node_modules/execa/index.js:231:11
mozjpeg mnpm:8.0.0 STDERR      at process.processTicksAndRejections (node:internal/process/task_queues:105:5)
mozjpeg mnpm:8.0.0 STDERR      at async Promise.all (index 0)
```

This is due to `mozjpeg mnpm:8.0.0  must be built because it never has been before or the last one failed`. 
In the relaxed build I see
```
mozjpeg@npm:8.0.0 STDOUT mozjpeg pre-build test passed successfully
```

and here it says

```
mozjpeg mnpm:8.0.0 STDERR  getaddrinfo ENOTFOUND raw.githubusercontent.com
mozjpeg mnpm:8.0.0 STDERR  mozjpeg pre-build test failed
```
So in the relaxed sandbox it cannot connect to github and the pre-build test fail. A related isse https://github.com/svanderburg/node2nix/issues/123

This isn't directly in the `pgadmin` derivation, but in the `npm` build.
Since hydra also utilizes boxes with `sandbox = false` I would just leave it as is. If you have a good idea what I could try to fix this for a relaxed sandbox, let me know
