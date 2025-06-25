From: "JyJyJcr" <JyJyJcr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang-wrapper: cannot treat non-ASCII path correctly with locale env `LC_ALL=C`
Date: Wed, 25 Jun 2025 16:52:07 +0000
Message-ID: <419771.c3005474209@nixpkgs.nixlore.dev>
In-Reply-To: <419771@nixpkgs.nixlore.dev>
References: <419771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419771#issuecomment-3005474209
X-GitHub-Login: JyJyJcr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not `LC_ALL=C.UTF-8`?

I didn't/won't explicitly set `LC_ALL=C`, but `rustc` set it internally when invoking the linker, in order to avoid locale-related problems. (https://github.com/rust-lang/rust/blob/a17780db7b8eebbf42a1cbe6bc9cc83013820ba5/compiler/rustc_codegen_ssa/src/back/link.rs#L708) Though I couldn't find the documentation that the rust compiler supports non-ascii file path, it appears to do in practice.

And, it is notable that the unwrapped clang compiler/linker can handle non-ASCII paths even with `LC_ALL=C`. This can be verified by bypassing the wrapper like:

```sh
LC_ALL=C /nix/store/702wr5c2h7z8r6nhl7sjrw5d0af9xbdv-clang-19.1.7/bin/clang あ.c -fuse-ld=/nix/store/y027c8mz3c24xgm3p7q3y6mxc3bdw5n8-cctools-binutils-darwin-1010.6/bin/ld
```

This means the wrapper scripts unintentionally changes the compiler/linker behavior, means, breaks non-ASCII path support. Ideally, the wrapper should preserve the original behavior of the underlying compiler, unless it's intended to override it.
