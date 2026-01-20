From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminusdb: init at 12.0.2
Date: Tue, 20 Jan 2026 14:17:34 +0000
Message-ID: <303209.c3773111795@nixpkgs.nixlore.dev>
In-Reply-To: <303209@nixpkgs.nixlore.dev>
References: <303209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303209#issuecomment-3773111795
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 303209`
Commit: [`47082a0e323f605597fca881bf00f23a77abcf26`](https://github.com/NixOS/nixpkgs/commit/47082a0e323f605597fca881bf00f23a77abcf26) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/47082a0e323f605597fca881bf00f23a77abcf26..pull/303209/head))
Merge: [`e94594726d04b6f9e07c80913b48c8ce04b42440`](https://github.com/NixOS/nixpkgs/commit/e94594726d04b6f9e07c80913b48c8ce04b42440)

Logs: https://github.com/daniel-fahey/nixpkgs-review-gha/actions/runs/21174439038

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- terminusdb

---

Error logs: `aarch64-darwin`

terminusdb
<pre>  $ cd &quot;/nix/build/nix-6527-1300360779/source/src/rust/target/release/build/gmp-mpfr-sys-313d076518b7469d/out/build/system_libs&quot;
  $ #Check for system GMP
  $ printf &#x27;%s&#x27; &quot;/* system_&quot;... &gt; &quot;/nix/build/nix-6527-1300360779/source/src/rust/target/release/build/gmp-mpfr-sys-313d076518b7469d/out/build/system_libs/system_gmp.c&quot;
  $ cd &quot;/nix/build/nix-6527-1300360779/source/src/rust/target/release/build/gmp-mpfr-sys-313d076518b7469d/out/build/system_libs&quot; &amp;&amp; &quot;clang&quot; &quot;-fPIC&quot; &quot;system_gmp.c&quot; &quot;-lgmp&quot; &quot;-o&quot; &quot;system_gmp.exe&quot;

  --- stderr
  system_gmp.c:2:10: fatal error: &#x27;gmp.h&#x27; file not found
      2 | #include &lt;gmp.h&gt;
        |          ^~~~~~~
  1 error generated.

  thread &#x27;main&#x27; (159922) panicked at /nix/build/nix-6527-1300360779/cargo-vendor-dir/gmp-mpfr-sys-1.5.3/build.rs:1198:13:
  Program failed with code 1: cd &quot;/nix/build/nix-6527-1300360779/source/src/rust/target/release/build/gmp-mpfr-sys-313d076518b7469d/out/build/system_libs&quot; &amp;&amp; &quot;clang&quot; &quot;-fPIC&quot; &quot;system_gmp.c&quot; &quot;-lgmp&quot; &quot;-o&quot; &quot;system_gmp.exe&quot;
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
make[2]: *** [distribution/Makefile.rust:53: src/rust/target/release/libterminusdb_dylib.dylib] Error 101
make[2]: Leaving directory &#x27;/nix/build/nix-6527-1300360779/source&#x27;
make[1]: *** [distribution/Makefile.prolog:96: src/rust/librust.dylib] Error 2
make[1]: Leaving directory &#x27;/nix/build/nix-6527-1300360779/source&#x27;
make: *** [Makefile:12: default] Error 2</pre>
