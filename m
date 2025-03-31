From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] judy: make build reproducible by removing timestamps from manpages and LC_UUID on macos
Date: Mon, 31 Mar 2025 18:39:49 +0000
Message-ID: <394620.c2767091030@nixpkgs.nixlore.dev>
In-Reply-To: <394620@nixpkgs.nixlore.dev>
References: <394620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394620#issuecomment-2767091030
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested this on MacOS but it looks like this is not reproducible.

```
udy> make[2]: Entering directory '/private/tmp/nix-build-judy-1.0.5.drv-0/judy-1.0.5'
judy> make[2]: Nothing to be done for 'install-exec-am'.
judy> make[2]: Nothing to be done for 'install-data-am'.
judy> make[2]: Leaving directory '/private/tmp/nix-build-judy-1.0.5.drv-0/judy-1.0.5'
judy> make[1]: Leaving directory '/private/tmp/nix-build-judy-1.0.5.drv-0/judy-1.0.5'
judy> Running phase: fixupPhase
judy> checking for references to /private/tmp/nix-build-judy-1.0.5.drv-0/ in /nix/store/6byni64m43slmxa3hm4jmry6r3hbaalf-judy-1.0.5...
judy> gzipping man pages under /nix/store/6byni64m43slmxa3hm4jmry6r3hbaalf-judy-1.0.5/share/man/
judy> patching script interpreter paths in /nix/store/6byni64m43slmxa3hm4jmry6r3hbaalf-judy-1.0.5
judy> stripping (with command strip and flags -S) in  /nix/store/6byni64m43slmxa3hm4jmry6r3hbaalf-judy-1.0.5/lib
error: derivation 'nzssgvbc9z1nv70vpd6xjiq45bxcvkp2-judy-1.0.5.drv' may not be deterministic: outputs differ
         output '/nix/store/pg3rddz73hnhrbylwppzfizhx4malnbx-judy-1.0.5' differs
```

The commands I run are:

- `nix build .#judy`
- `nix build .#judy --rebuild`
