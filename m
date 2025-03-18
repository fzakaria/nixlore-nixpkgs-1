From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Linux Kernel Toolchain Selection Fixes
Date: Tue, 18 Mar 2025 22:52:37 +0000
Message-ID: <390631.c2734907246@nixpkgs.nixlore.dev>
In-Reply-To: <390631@nixpkgs.nixlore.dev>
References: <390631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390631#issuecomment-2734907246
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even on 48a0850c15b8123b506b4cc1d79079c518688140, `pkgsLLVM.linux_latest` fails to build with:

```
       >   RUSTC P rust/libmacros.so
       >   BINDGEN rust/bindings/bindings_generated.rs
       > panicked at main.rs:45:36:
       > Unable to generate bindings: ClangDiagnostic("error: argument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument]\n")
       > make[3]: *** [../rust/Makefile:284: rust/bindings/bindings_generated.rs] Error 101
       > make[3]: *** Deleting file 'rust/bindings/bindings_generated.rs'
       > make[2]: *** [/build/linux-6.12.5/Makefile:1210: prepare] Error 2
```
