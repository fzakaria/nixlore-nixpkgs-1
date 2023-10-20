From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pysequoia: 0.1.14 -> 0.1.20
Date: Fri, 20 Oct 2023 04:51:16 +0000
Message-ID: <262091.c1772077882@nixpkgs.nixlore.dev>
In-Reply-To: <262091@nixpkgs.nixlore.dev>
References: <262091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262091#issuecomment-1772077882
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that `libiconv` is required for darwin's buildInputs.
```
       >   = note: ld: library not found for -liconv
       >           clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
       >           
       >
       > error: could not compile `nettle-sys` (build script) due to previous error
       > 💥 maturin failed
       >   Caused by: Failed to build a native library through cargo
       >   Caused by: Cargo build finished with "exit status: 101": `CARGO_ENCODED_RUSTFLAGS="-C\u{1f}target-feature=-crt-static" PYO3_ENVIRONMENT_SIGNATURE="cpython-3.11-64bit" PYO3_PYTHON="/nix/store/yqs2zxkxn61xzimdaz1pbgawk2lnm0d8-python3-3.11.4/bin/python3" PYTHON_SYS_EXECUTABLE="/nix/store/yqs2zxkxn61xzimdaz1pbgawk2lnm0d8-python3-3.11.4/bin/python3" "cargo" "rustc" "--jobs" "1" "--target" "x86_64-apple-darwin" "--message-format" "json-render-diagnostics" "--frozen" "--manifest-path" "/private/tmp/nix-build-python3.11-pysequoia-0.1.20.drv-0/pysequoia-0.1.20/Cargo.toml" "--release" "--lib" "--" "-C" "link-arg=-undefined" "-C" "link-arg=dynamic_lookup" "-C" "link-args=-Wl,-install_name,@rpath/pysequoia.cpython-311-darwin.so" "-C" "link-arg=-s"`
       For full logs, run 'nix log /nix/store/158n4c1pw77hs5f5k59lxfsnaz6lhx3c-python3.11-pysequoia-0.1.20.drv'.
```
