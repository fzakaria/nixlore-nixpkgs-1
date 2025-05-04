From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meowpdf: init at 1.0.0
Date: Sun, 04 May 2025 22:26:07 +0000
Message-ID: <404117.c2849472138@nixpkgs.nixlore.dev>
In-Reply-To: <404117@nixpkgs.nixlore.dev>
References: <404117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404117#issuecomment-2849472138
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin builds fail with

```
   Compiling notify v6.1.1
error[E0432]: unresolved import `fsevent_sys`
  --> /private/tmp/nix-build-meowpdf-1.0.0.drv-1/meowpdf-1.0.0-vendor/notify-6.1.1/src/fsevent.rs:19:5
   |
19 | use fsevent_sys as fs;
   |     ^^^^^^^^^^^^^^^^^ no external crate `fsevent_sys`

error[E0432]: unresolved import `fsevent_sys`
  --> /private/tmp/nix-build-meowpdf-1.0.0.drv-1/meowpdf-1.0.0-vendor/notify-6.1.1/src/fsevent.rs:20:5
   |
20 | use fsevent_sys::core_foundation as cf;
   |     ^^^^^^^^^^^ use of unresolved module or unlinked crate `fsevent_sys`
   |
   = help: if you wanted to use a crate named `fsevent_sys`, use `cargo add fsevent_sys` to add it to your `Cargo.toml`

For more information about this error, try `rustc --explain E0432`.
error: could not compile `notify` (lib) due to 2 previous errors
warning: build failed, waiting for other jobs to finish...
```
