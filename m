From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manix: 0.7.1 -> 0.8.0
Date: Sun, 28 Jan 2024 06:44:23 +0000
Message-ID: <280617.c1913476099@nixpkgs.nixlore.dev>
In-Reply-To: <280617@nixpkgs.nixlore.dev>
References: <280617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280617#issuecomment-1913476099
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full back-trace is here.
```console
$ RUST_BACKTRACE=full ~/result/bin/manix mergeAttrs
Building Nixpkgs comments cache...
thread '<unnamed>' panicked at src/comments_docsource.rs:194:60:
called `Result::unwrap()` on an `Err` value: UnexpectedWanted(TOKEN_AT, 220..221, [TOKEN_L_PAREN, TOKEN_REC, TOKEN_L_BRACE, TOKEN_L_BRACK, TOKEN_STRING_START, TOKEN_IDENT])
stack backtrace:
   0:     0x555ef67c638b - <std::sys_common::backtrace::_print::DisplayBacktrace as core::fmt::Display>::fmt::h85e32f8f7b08f729
   1:     0x555ef67fd890 - core::fmt::write::hae1cf5cde4ee2188
   2:     0x555ef67bb2d5 - std::io::Write::write_fmt::h4ae54bff47727b29
   3:     0x555ef67c6164 - std::sys_common::backtrace::print::hea248a594c5888cf
   4:     0x555ef67c6db7 - std::panicking::default_hook::{{closure}}::h545cae1ad29f25d2
   5:     0x555ef67c6b04 - std::panicking::default_hook::hc1d7fee5faf0cc8a
   6:     0x555ef67c7318 - std::panicking::rust_panic_with_hook::h0e7975574d129b7c
   7:     0x555ef67c71fe - std::panicking::begin_panic_handler::{{closure}}::h420dcc10a77211ab
   8:     0x555ef67c65a6 - std::sys_common::backtrace::__rust_end_short_backtrace::he6597460302ecd4a
   9:     0x555ef67c6f62 - rust_begin_unwind
  10:     0x555ef66ff025 - core::panicking::panic_fmt::h3cf3338e18ada46e
  11:     0x555ef66fefe3 - core::result::unwrap_failed::h22597ad5fa95281f
  12:     0x555ef6769aaf - <manix::comments_docsource::CommentsDatabase as manix::DocSource>::update::{{closure}}::h88bbede1ba90a798
  13:     0x555ef676977a - <rayon::iter::map::MapFolder<C,F> as rayon::iter::plumbing::Folder<T>>::consume::h8085d629cdb40bbf
  14:     0x555ef6766d22 - rayon::iter::plumbing::bridge_producer_consumer::helper::h4157951f8fb89844
  15:     0x555ef677c0d2 - rayon_core::job::StackJob<L,F,R>::run_inline::he56845543e1811ba
  16:     0x555ef6776c56 - rayon_core::join::join_context::{{closure}}::hda1efde214f4edf5
  17:     0x555ef6766e19 - rayon::iter::plumbing::bridge_producer_consumer::helper::h4157951f8fb89844
  18:     0x555ef6776a86 - rayon_core::join::join_context::{{closure}}::hda1efde214f4edf5
  19:     0x555ef6766e19 - rayon::iter::plumbing::bridge_producer_consumer::helper::h4157951f8fb89844
  20:     0x555ef6776a86 - rayon_core::join::join_context::{{closure}}::hda1efde214f4edf5
  21:     0x555ef6766e19 - rayon::iter::plumbing::bridge_producer_consumer::helper::h4157951f8fb89844
  22:     0x555ef677c0d2 - rayon_core::job::StackJob<L,F,R>::run_inline::he56845543e1811ba
  23:     0x555ef6776c56 - rayon_core::join::join_context::{{closure}}::hda1efde214f4edf5
  24:     0x555ef6766e19 - rayon::iter::plumbing::bridge_producer_consumer::helper::h4157951f8fb89844
  25:     0x555ef6776a86 - rayon_core::join::join_context::{{closure}}::hda1efde214f4edf5
  26:     0x555ef6766e19 - rayon::iter::plumbing::bridge_producer_consumer::helper::h4157951f8fb89844
  27:     0x555ef677e0af - <rayon_core::job::StackJob<L,F,R> as rayon_core::job::Job>::execute::hb6e105b752872627
  28:     0x555ef66faa58 - rayon_core::registry::WorkerThread::wait_until_cold::hc583e99eff65099f
  29:     0x555ef67a7302 - rayon_core::registry::ThreadBuilder::run::h6c241f9408aa5070
  30:     0x555ef67a9e7a - std::sys_common::backtrace::__rust_begin_short_backtrace::h1c1aa5733d7dad65
  31:     0x555ef67ab8ef - core::ops::function::FnOnce::call_once{{vtable.shim}}::hd1024c89ad043895
  32:     0x555ef67e1805 - std::sys::unix::thread::Thread::new::thread_start::h198fdf616b50df6b
  33:     0x7f0d95c07333 - start_thread
  34:     0x7f0d95c89efc - __clone3
  35:                0x0 - <unknown>
```
**Update:** wait, I can't run the unmerged version as well:
```console
$ nix eval nixpkgs#manix.version
"0.7.1"

$ nix run nixpkgs#manix -- mergeAttrs
Building Nixpkgs comments cache...
thread '<unnamed>' panicked at src/comments_docsource.rs:194:60:
called `Result::unwrap()` on an `Err` value: UnexpectedWanted(TOKEN_AT, 220..221, [TOKEN_L_PAREN, TOKEN_REC, TOKEN_L_BRACE, TOKEN_L_BRACK, TOKEN_STRING_START, TOKEN_IDENT])
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
It looks like something in nixpkgs breaks the parser... So should I raise an issue at nix-community/manix?
