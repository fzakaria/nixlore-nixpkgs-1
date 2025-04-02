From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: fix reproducibility issues
Date: Wed, 02 Apr 2025 09:56:07 +0000
Message-ID: <393724.c2772053373@nixpkgs.nixlore.dev>
In-Reply-To: <393724@nixpkgs.nixlore.dev>
References: <393724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393724#issuecomment-2772053373
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this might be relevant, I'm not an expert though
```
 rg LG_VADDR -B5 -A5
pkgs/development/compilers/rust/rustc.nix
298-        --replace-fail "/usr/bin/strip" "${lib.getExe' llvmShared "llvm-strip"}"
299-    ''
300-    + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) ''
301-      # See https://github.com/jemalloc/jemalloc/issues/1997
302-      # Using a value of 48 should work on both emulated and native x86_64-darwin.
303:      export JEMALLOC_SYS_WITH_LG_VADDR=48
304-    ''
305-    + lib.optionalString (!(finalAttrs.src.passthru.isReleaseTarball or false)) ''
306-      mkdir .cargo
307-      cat > .cargo/config.toml <<\EOF
308-      [source.crates-io]
```
