From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-tools: 1.216.0 -> 1.217.0
Date: Wed, 11 Sep 2024 12:53:56 +0000
Message-ID: <341059.c2343590484@nixpkgs.nixlore.dev>
In-Reply-To: <341059@nixpkgs.nixlore.dev>
References: <341059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341059#issuecomment-2343590484
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to reproduce and I found a similar error on another test (on aarch64-linux too):

```
failures:

---- "tests/cli/wit-directory-output-in-deps-folder-with-multiple-version.wit" ----
failed test "tests/cli/wit-directory-output-in-deps-folder-with-multiple-version.wit"

Caused by:
    Broken pipe (os error 32)

---- "tests/cli/wit-directory-output-valid.wit" ----
failed test "tests/cli/wit-directory-output-valid.wit"

Caused by:
    Broken pipe (os error 32)


failures:
    "tests/cli/wit-directory-output-in-deps-folder-with-multiple-version.wit"
    "tests/cli/wit-directory-output-valid.wit"

test result: FAILED. 104 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.12s

error: test failed, to rerun pass `-p wasm-tools --test cli`
error: builder for '/nix/store/8giijrm17iphm9hyrwf6vxm0n6cg5rdq-wasm-tools-1.217.0.drv' failed with exit code 101;
       last 10 log lines:
       >     Broken pipe (os error 32)
       >
       >
       > failures:
       >     "tests/cli/wit-directory-output-in-deps-folder-with-multiple-version.wit"
       >     "tests/cli/wit-directory-output-valid.wit"
       >
       > test result: FAILED. 104 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.12s
       >
       > error: test failed, to rerun pass `-p wasm-tools --test cli`
       For full logs, run 'nix log /nix/store/8giijrm17iphm9hyrwf6vxm0n6cg5rdq-wasm-tools-1.217.0.drv'.
```

If I find the time, I'll have a look at what's going on.
