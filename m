From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ringboard: init at 0.5.1
Date: Wed, 07 Aug 2024 06:25:42 +0000
Message-ID: <332914.c2272712051@nixpkgs.nixlore.dev>
In-Reply-To: <332914@nixpkgs.nixlore.dev>
References: <332914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332914#issuecomment-2272712051
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently fails with:
```
   Compiling supercilex-tests v0.4.8
error[E0554]: `#![feature]` may not be used on the stable release channel
 --> /build/ringboard-0.5.1-vendor.tar.gz/supercilex-tests/src/lib.rs:1:12
  |
1 | #![feature(exit_status_error)]
  |            ^^^^^^^^^^^^^^^^^

error[E0599]: no method named `as_flattened` found for array `[[&str; 2]; 14]` in the current scope
  --> /build/ringboard-0.5.1-vendor.tar.gz/supercilex-tests/src/lib.rs:55:10
   |
39 |           let config = [
   |  ______________________-
40 | |             ["-W", "clippy::all"],
41 | |             ["-W", "clippy::pedantic"],
42 | |             ["-W", "clippy::nursery"],
...  |
54 | |         ]
55 | |         .as_flattened();
   | |_________-^^^^^^^^^^^^
   |
help: there is a method `flatten` with a similar name
   |
55 |         .flatten();
   |          ~~~~~~~

Some errors have detailed explanations: E0554, E0599.
For more information about an error, try `rustc --explain E0554`.
```
