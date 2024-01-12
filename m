From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-lsp-booster: init at v0.1.1
Date: Fri, 12 Jan 2024 05:29:54 +0000
Message-ID: <279902.c1888459892@nixpkgs.nixlore.dev>
In-Reply-To: <279902@nixpkgs.nixlore.dev>
References: <279902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279902#issuecomment-1888459892
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a test failing.
```
error: test failed, to rerun pass `--test bytecode_test`
error: builder for '/nix/store/4dxi65s5iwyhf1wg3b8j3fn30n4fw56n-emacs-lsp-booster-0.1.1.drv' failed with exit code 101;
       last 25 log lines:
       > Testing publishDiagnostics2.json (~12KB), object type = Alist
       > Json: 7825 bytes, Bytecode: 4113 bytes, ratio=0.5256230031948882
       > Testing completion.json (~100KB), object type = Hashtable
       > Json: 61979 bytes, Bytecode: 85818 bytes, ratio=1.3846302779973862
       > Testing completion2.json (~100KB), object type = Hashtable
       > Json: 63176 bytes, Bytecode: 87431 bytes, ratio=1.383927440800304
       > Testing completion3.json (~4KB), object type = Hashtable
       > Json: 2993 bytes, Bytecode: 4258 bytes, ratio=1.422652856665553
       > Testing publishDiagnostics.json (~12KB), object type = Hashtable
       > Json: 8288 bytes, Bytecode: 9928 bytes, ratio=1.1978764478764479
       > Testing publishDiagnostics2.json (~12KB), object type = Hashtable
       > Json: 7825 bytes, Bytecode: 9151 bytes, ratio=1.1694568690095846
       > Testing huge array (100000 elements)
       > Json: 788891 bytes, Bytecode: 3194374 bytes, ratio=4.049195642997575
       > thread 'test_bytecode' panicked at tests/bytecode_test.rs:45:5:
       > assertion failed: emacs_return_code.success()
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       >
       > failures:
       >     test_bytecode
       >
       > test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 23.96s
       >
       > error: test failed, to rerun pass `--test bytecode_test`
       For full logs, run 'nix log /nix/store/4dxi65s5iwyhf1wg3b8j3fn30n4fw56n-emacs-lsp-booster-0.1.1.drv'.
```
