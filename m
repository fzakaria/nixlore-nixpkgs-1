From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: rustowl
Date: Tue, 18 Feb 2025 19:54:41 +0000
Message-ID: <383059.c2666803082@nixpkgs.nixlore.dev>
In-Reply-To: <383059@nixpkgs.nixlore.dev>
References: <383059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383059#issuecomment-2666803082
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build on our version of rust:
See logs:
```
   Compiling tokio-util v0.7.13
   Compiling icu_properties v1.5.1
   Compiling models v0.1.0 (/build/source/rustowl/models)
   Compiling icu_normalizer v1.5.0
   Compiling idna_adapter v1.2.0
   Compiling idna v1.0.3
   Compiling url v2.5.4
   Compiling rustowl-core v0.1.0 (/build/source/rustowl/rustowl-core)
error[E0554]: `#![feature]` may not be used on the stable release channel
 --> rustowl-core/src/lib.rs:1:1
  |
1 | #![feature(rustc_private)]
  | ^^^^^^^^^^^^^^^^^^^^^^^^^^

   Compiling lsp-types v0.94.1
error[E0616]: field `local_map` of struct `rustc_borrowck::borrow_set::BorrowSet` is private
   --> rustowl-core/src/analyze.rs:108:18
    |
108 |                 .local_map
    |                  ^^^^^^^^^ private field

Some errors have detailed explanations: E0554, E0616.
For more information about an error, try `rustc --explain E0554`.
error: could not compile `rustowl-core` (lib) due to 2 previous errors
```

If we set `env.RUSTC_BOOTSTRAP = "1";` it gets rid of the first error, but not the second.
Maybe there's a workaround, but I don't know about it.
