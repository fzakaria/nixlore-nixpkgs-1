From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] bazel_6: fix CLang 16 Werror-s on darwin
Date: Thu, 30 Nov 2023 22:23:49 +0000
Message-ID: <271162.c1834655622@nixpkgs.nixlore.dev>
In-Reply-To: <271162@nixpkgs.nixlore.dev>
References: <271162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271162#issuecomment-1834655622
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change looks ok but it doesn't seem enough or it's not targeting the right issue, because the build is still broken:

```
error: builder for '/nix/store/6xqw5b8y991kzml4jprhm771l172xpfi-bazel-6.4.0.drv' failed with exit code 1;
       last 10 log lines:
       > clang-16: warning: argument unused during compilation: '-stdlib=libc++' [-Wunused-command-line-argument]
       > Usage: /nix/store/wr2cynhwnw6rpvrdl3ws4iva73aabxk7-cctools-llvm-16.0.6-973.0.1/bin/install_name_tool [-change old new] ... [-rpath old new] ... [-add_rpath new] ... [-delete_rpath old] ... [-id name] input
       > INFO: Elapsed time: 24.555s, Critical Path: 5.51s
       > INFO: 94 processes: 59 internal, 35 processwrapper-sandbox.
       > FAILED: Build did NOT complete successfully
       > //examples/java-native/src/test/java/com/example/myproject:hello      NO STATUS
       > //examples/cpp:hello-success_test                               FAILED TO BUILD
       >
       > Executed 0 out of 2 tests: 1 fails to build and 1 was skipped.
       > 
       For full logs, run 'nix log /nix/store/6xqw5b8y991kzml4jprhm771l172xpfi-bazel-6.4.0.drv'.
```
