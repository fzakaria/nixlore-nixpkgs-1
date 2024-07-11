From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust debug symbols don't work on aarch64-darwin
Date: Thu, 11 Jul 2024 14:07:22 +0000
Message-ID: <262131.c2223035848@nixpkgs.nixlore.dev>
In-Reply-To: <262131@nixpkgs.nixlore.dev>
References: <262131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262131#issuecomment-2223035848
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so I think the aarch64-darwin debug issue can be summarized as:

- the debug info seems to be stored in `deps/*.rcgu.o` (and perhaps other files in `deps/`) if `split-debuginfo=unpacked`
- the debug info seems to be stored in `*.dSYM` (which happens to be a symlink to a file in `deps/`) if `split-debuginfo=packed`
- `unpacked` is the `cargo` (and therefore nix) default (even though `unpacked` is the `rustc` default)
- [a few more details on packed vs unpacked](https://github.com/NixOS/nixpkgs/issues/282900#issuecomment-2221662074)

We currently leave both `deps/*.rcgu.o` and `*.dSYM` in the build directory; neither are copied into `$out`.

I so far haven't gotten things to work by copying `deps/*.rcgu.o` into `$out`, but copying the `.dSYM` file (or creating a new one with `dsymutil`) seems to work.

I think changing the default for darwin to `split-debuginfo=packed` and copying the `.dSYM` file will be the easiest way to get this working.
