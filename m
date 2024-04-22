From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zig_0_11
Date: Mon, 22 Apr 2024 14:30:38 +0000
Message-ID: <299091.c2069668291@nixpkgs.nixlore.dev>
In-Reply-To: <299091@nixpkgs.nixlore.dev>
References: <299091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299091#issuecomment-2069668291
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I don't know why that could be. Indeed, hydra built successfully, and `nix build` downloads from the cache, but trying to reproduce the result fails with the exact same error as before.

```sh
$ checkout 92d295f
$ nix build --print-out-paths --no-link .#zig
/nix/store/divv53p9wjrsqvi3g6v3c0vabvhcb3z3-zig-0.11.0
$ nix build --rebuild .#zig
error: builder for '/nix/store/93wiqvqj0xm7bw8difdzdixjxb0rx26y-zig-0.11.0.drv' failed with exit code 2;
       last 10 log lines:
       > static inline bool zig_subo_u64(uint64_t *res, uint64_t lhs, uint64_t rhs, uint8_t bits) {
       >                                           ^
       > 44 warnings generated.
       > [ 94%] Linking CXX executable zig2
       > [ 94%] Built target zig2
       > [100%] Building stage3
       > error: unable to create compilation: DarwinSdkNotFound
       > make[2]: *** [CMakeFiles/stage3.dir/build.make:73: stage3/bin/zig] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:196: CMakeFiles/stage3.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/93wiqvqj0xm7bw8difdzdixjxb0rx26y-zig-0.11.0.drv'.
$ nix-shell -p nix-info --run "nix-info -m" | grep sandbox
 - sandbox: `yes`
 ```
 
I also tried to check out the commit of [the very first successful build](https://hydra.nixos.org/build/256019393) that all the subsequent ones were cached from (3118b08635f5bd23d4daa1465571030683f38d1a), but that had the exact same result.
 
So it seems the build is very much not reproducible, meaning any change to zig's inputs might cause a rebuild that fails.

The derivation path on hydra (`/nix/store/93wiqvqj0xm7bw8difdzdixjxb0rx26y-zig-0.11.0.drv`) is also the exact same as the derivation that fails to build for me, so this is not caused by some stray files sitting in my repo.

There's some impurity here, but I can't say what it might be.
