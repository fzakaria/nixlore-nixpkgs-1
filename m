From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracexec: Packaging improvements
Date: Fri, 17 May 2024 20:17:50 +0000
Message-ID: <310158.c2118323845@nixpkgs.nixlore.dev>
In-Reply-To: <310158@nixpkgs.nixlore.dev>
References: <310158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310158#issuecomment-2118323845
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this seems to introduce a build failure in the check phase on aarch64-linux:

Relevant log:
```
buildPhase completed in 2 minutes 43 seconds
Running phase: checkPhase
Executing cargoCheckHook
++ cargo test -j 4 --profile release --target aarch64-unknown-linux-gnu --frozen -- --test-threads=4 --skip=cli::test::log_mode_without_args_works --skip=tracer::test::tracer_emits_exec_event
   Compiling proc-macro2 v1.0.81
   Compiling unicode-ident v1.0.12
   Compiling cfg-if v1.0.0
   Compiling libc v0.2.154
   Compiling autocfg v1.3.0
   Compiling memchr v2.7.2
error: linker `aarch64-linux-gnu-gcc` not found
  |
  = note: No such file or directory (os error 2)

error: could not compile `proc-macro2` (build script) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
error: could not compile `libc` (build script) due to 1 previous error
```
Edit: ofborg logs: https://logs.ofborg.org/?key=nixos/nixpkgs.310158&attempt_id=2fc50c54-2fc3-4592-9531-96631b6355dd
