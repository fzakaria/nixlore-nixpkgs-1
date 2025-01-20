From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envelope: init at 0-unstable-2025-01-17
Date: Mon, 20 Jan 2025 11:03:35 +0000
Message-ID: <375300.c2602115516@nixpkgs.nixlore.dev>
In-Reply-To: <375300@nixpkgs.nixlore.dev>
References: <375300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375300#issuecomment-2602115516
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build currently fails with
```
       > error[E0658]: use of unstable library feature 'async_closure'
       >    --> envelib/src/imap/session.rs:326:17
       >     |
       > 326 |         for<'a> <F as AsyncFnOnce<(&'a mut Client,)>>::CallOnceFuture: Send,
       >     |                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >     |
       >     = note: see issue #62290 <https://github.com/rust-lang/rust/issues/62290> for more information
       >     = help: add `#![feature(async_closure)]` to the crate attributes to enable
       >     = note: this compiler was built on 2024-11-26; consider upgrading it if it is out of date
       >
       > For more information about this error, try `rustc --explain E0658`.
       > error: could not compile `envelib` (lib) due to 31 previous errors
```
I tried setting `env.RUSTC_BOOTSTRAP = 1;` but this doesn't seem to help in this case :(

Do you know how to fix this @lasandell?
