From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: static compiling rust for aarch64-unknown-linux-musl results in undefined reference to `getauxval'
Date: Sat, 25 Nov 2023 23:40:36 +0000
Message-ID: <264687.c1826443577@nixpkgs.nixlore.dev>
In-Reply-To: <264687@nixpkgs.nixlore.dev>
References: <264687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264687#issuecomment-1826443577
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made an example repo to hopefully make it easier to reproduce: https://github.com/n8henrie/nixpkgs-issue-264687

It seems that depending on / using `hyper_proxy` is sufficient to reproduce the issue (I presume because of its downstream use of `openssl` -> `openssl-sys`).

```console
$ nix build --builders '' github:n8henrie/nixpkgs-issue-264687
error: builder for '/nix/store/mzbkyvwj35n5wwv6bcw1b0h631ixff5g-nixpkgs-issue-264687-example-aarch64-unknown-linux-musl.drv' failed with exit code 101;
       last 10 log lines:
       >           /nix/store/flrx5swv7a6g4lxb2004g5pfwg933nzi-aarch64-unknown-linux-musl-binutils-2.40/bin/aarch64-unknown-linux-musl-ld: /nix/store/imfslavps8w7la48kiyywnq08c56zyr0-aarch64-unknown-linux-musl-rustc-1.73.0/lib/rustlib/aarch64-unknown-linux-musl/lib/libcompiler_builtins-e29f93580d4466a0.rlib(d24dc0111d2d0654-cpu_model.o): in function `init_cpu_features':
       >           cpu_model.c:(.text.startup.init_cpu_features+0x24): undefined reference to `getauxval'
       >           /nix/store/flrx5swv7a6g4lxb2004g5pfwg933nzi-aarch64-unknown-linux-musl-binutils-2.40/bin/aarch64-unknown-linux-musl-ld: cpu_model.c:(.text.startup.init_cpu_features+0x30): undefined reference to `getauxval'
       >           collect2: error: ld returned 1 exit status
       >           
       >   = note: some `extern` functions couldn't be found; some native libraries may need to be installed or have their path specified
       >   = note: use the `-l` flag to specify native libraries to link
       >   = note: use the `cargo:rustc-link-lib` directive to specify the native libraries to link with Cargo (see https://doc.rust-lang.org/cargo/reference/build-scripts.html#cargorustc-link-libkindname)
       >
       > error: could not compile `nixpkgs-issue-264687-example` (bin "nixpkgs-issue-264687-example") due to previous error
```
