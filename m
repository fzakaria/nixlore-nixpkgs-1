From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] sbcl: remove patches, enable checks, allow overriding
Date: Sun, 04 Feb 2024 00:08:35 +0000
Message-ID: <262107.c1925494318@nixpkgs.nixlore.dev>
In-Reply-To: <262107@nixpkgs.nixlore.dev>
References: <262107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262107#issuecomment-1925494318
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Good news: I know why the test fails. Bad news: I have no idea why it works on your machine.
> 
> Basically when `:environment` is passed it is set then `execvp` is called. Yep, `PATH` is taken from the override environment which only contains a single intentionally-nonsense variable. `execvp` still tried `/bin` `/usr/bin` `/run/current-system/sw/bin` but none of these contain `env`.

OHHHHHHHH MY DAYS of course oh man that is so obvious thank you. Ok I will fix this.

Meanwhile, my machine strays ever further from God's path:

```
sbcl> ::: Running :ADDRESS-BASED-SXHASH-GCING
sbcl> CORRUPTION WARNING in SBCL pid 957 tid 957:
sbcl> Memory fault at 0x3f0 (pc=0x44ab97, fp=0x7ffff417e5b0, sp=0x7ffff417e4e0) tid 957
sbcl> The integrity of this image is possibly compromised.
sbcl> Exiting.
sbcl>    0: fp=0x7ffff417e5b0 pc=0x44ab97 Foreign function run_compaction
sbcl>    1: fp=0x7ffff417e610 pc=0x449857 Foreign function mr_collect_garbage
sbcl>    2: fp=0x7ffff417e670 pc=0x43a4b9 Foreign function garbage_collect_generation
sbcl>    3: fp=0x7ffff417e720 pc=0x43ae1b Foreign function collect_garbage
sbcl>    4: fp=0x7ffff417e738 pc=0x10011c83a7 SB-KERNEL::COLLECT-GARBAGE
sbcl>    5: fp=0x7ffff417e7d8 pc=0x10011c8bc4 (FLET "WITHOUT-GCING-BODY-5" :IN SB-KERNEL::SUB-GC)
sbcl>    6: fp=0x7ffff417e878 pc=0x10011c891d (FLET "WITHOUT-INTERRUPTS-BODY-1" :IN SB-KERNEL::SUB-GC)
sbcl>    7: fp=0x7ffff417e918 pc=0x10011c86fc SB-KERNEL::SUB-GC
sbcl>    8: fp=0x7ffff417e938 pc=0x10011c913e SB-EXT::GC
sbcl>    9: fp=0x7ffff417e9a0 pc=0x1001f9e50d (LAMBDA () :IN "/build/sbcl-2.4.1/tests/hash-2.pure.lisp")
sbcl>   10: fp=0x7ffff417ebb0 pc=0x1001f5a9e5 TEST-UTIL::RUN-TEST
sbcl>   11: fp=0x7ffff417ec88 pc=0x1001069415 SB-INT::SIMPLE-EVAL-IN-LEXENV
sbcl>   12: fp=0x7ffff417ecb0 pc=0x1001069b39 SB-EXT::EVAL-TLF
sbcl>   13: fp=0x7ffff417ef08 pc=0x100126a012 (LABELS SB-FASL::EVAL-FORM :IN SB-INT::LOAD-AS-SOURCE)
sbcl>   14: fp=0x7ffff417f020 pc=0x1001269935 (LAMBDA (SB-KERNEL::FORM &KEY :CURRENT-INDEX &ALLOW-OTHER-KEYS) :IN SB-INT::LOAD-AS-SOURCE)
sbcl>   15: fp=0x7ffff417f0d0 pc=0x10007c8812 SB-C::%DO-FORMS-FROM-INFO
sbcl>   16: fp=0x7ffff417f2e0 pc=0x100126920e SB-INT::LOAD-AS-SOURCE
sbcl>   17: fp=0x7ffff417f3f8 pc=0x100126bcc7 (LABELS SB-FASL::LOAD-STREAM-1 :IN LOAD)
sbcl>   18: fp=0x7ffff417f490 pc=0x100126a6ac SB-FASL::CALL-WITH-LOAD-BINDINGS
sbcl>   19: fp=0x7ffff417f5a8 pc=0x100126b74c LOAD
sbcl>   20: fp=0x7ffff417f600 pc=0x10029aa23b RUN-TESTS::LOAD-TEST
sbcl>   21: fp=0x7ffff417f7f8 pc=0x1004909ea9 RUN-TESTS::PURE-RUNNER
sbcl>   22: fp=0x7ffff417f890 pc=0x10029abbcd RUN-TESTS::RUN-ALL
sbcl>   23: fp=0x7ffff417f968 pc=0x1001069415 SB-INT::SIMPLE-EVAL-IN-LEXENV
sbcl>   24: fp=0x7ffff417f980 pc=0x100106993d EVAL
sbcl>   25: fp=0x7ffff417fb90 pc=0x100106c5fe SB-IMPL::PROCESS-EVAL/LOAD-OPTIONS
sbcl>   26: fp=0x7ffff417fdd8 pc=0x100106e77c SB-IMPL::TOPLEVEL-INIT
sbcl>   27: fp=0x7ffff417fe70 pc=0x1001496f91 (FLET SB-UNIX::BODY :IN SB-IMPL::START-LISP)
sbcl>   28: fp=0x7ffff417ff30 pc=0x1001496d8f (FLET "WITHOUT-INTERRUPTS-BODY-3" :IN SB-IMPL::START-LISP)
sbcl>   29: fp=0x7ffff417ffc8 pc=0x1001496bb8 SB-IMPL::%START-LISP
sbcl> test failed, expected 104 return code, got 1
error: builder for '/nix/store/qlhj70qazk5dvrihlxkq9kk2n631nl5y-sbcl-2.4.1.drv' failed with exit code 1;
       last 10 log lines:
       >   21: fp=0x7ffff417f7f8 pc=0x1004909ea9 RUN-TESTS::PURE-RUNNER
       >   22: fp=0x7ffff417f890 pc=0x10029abbcd RUN-TESTS::RUN-ALL
       >   23: fp=0x7ffff417f968 pc=0x1001069415 SB-INT::SIMPLE-EVAL-IN-LEXENV
       >   24: fp=0x7ffff417f980 pc=0x100106993d EVAL
       >   25: fp=0x7ffff417fb90 pc=0x100106c5fe SB-IMPL::PROCESS-EVAL/LOAD-OPTIONS
       >   26: fp=0x7ffff417fdd8 pc=0x100106e77c SB-IMPL::TOPLEVEL-INIT
       >   27: fp=0x7ffff417fe70 pc=0x1001496f91 (FLET SB-UNIX::BODY :IN SB-IMPL::START-LISP)
       >   28: fp=0x7ffff417ff30 pc=0x1001496d8f (FLET "WITHOUT-INTERRUPTS-BODY-3" :IN SB-IMPL::START-LISP)
       >   29: fp=0x7ffff417ffc8 pc=0x1001496bb8 SB-IMPL::%START-LISP
       > test failed, expected 104 return code, got 1
       For full logs, run 'nix log /nix/store/qlhj70qazk5dvrihlxkq9kk2n631nl5y-sbcl-2.4.1.drv'.
```

I will try again I guess.
