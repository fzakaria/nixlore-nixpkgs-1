From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] aerogramme: unbroken
Date: Fri, 03 Jan 2025 00:56:42 +0000
Message-ID: <370395.c2568571323@nixpkgs.nixlore.dev>
In-Reply-To: <370395@nixpkgs.nixlore.dev>
References: <370395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370395#issuecomment-2568571323
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/xs7zisyk03pyfmqb366n7liyz7jn315i-aerogramme-0.3.0.drv' failed with exit code 101;
       last 25 log lines:
       >    --> aero-proto/src/dav/resource.rs:933:36
       >     |
       > 933 |     fn supported_properties(&self, user: &ArcUser) -> dav::PropName<All> {
       >     |                                    ^^^^ help: if this is intentional, prefix it with an underscore: `_user`
       >
       > warning: unused variable: `prop`
       >    --> aero-proto/src/dav/resource.rs:937:43
       >     |
       > 937 |     fn properties(&self, _user: &ArcUser, prop: dav::PropName<All>) -> PropertyStream<'static> {
       >     |                                           ^^^^ help: if this is intentional, prefix it with an underscore: `_prop`
       >
       > error[E0391]: cycle detected when optimizing MIR for `sasl::<impl at aero-proto/src/sasl.rs:77:1: 77:13>::run::{closure#0}::{closure#2}::{closure#0}::{closure#0}`
       >    --> aero-proto/src/sasl.rs:112:68
       >     |
       > 112 |                     let login = async |user: String, pass: String| self.login.login(user.as_str(), pass.as_str()).await.is_ok();
       >     |                                                                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >     |
       >     = note: ...which immediately requires optimizing MIR for `sasl::<impl at aero-proto/src/sasl.rs:77:1: 77:13>::run::{closure#0}::{closure#2}::{closure#0}::{closure#0}` again
       >     = note: cycle used when computing layout of `{async closure body@aero-proto/src/sasl.rs:112:68: 112:128}`
       >     = note: see https://rustc-dev-guide.rust-lang.org/overview.html#queries and https://rustc-dev-guide.rust-lang.org/query.html for more information
       >
       > For more information about this error, try `rustc --explain E0391`.
       > warning: `aero-proto` (lib) generated 19 warnings
       > error: could not compile `aero-proto` (lib) due to 1 previous error; 19 warnings emitted
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run 'nix log /nix/store/xs7zisyk03pyfmqb366n7liyz7jn315i-aerogramme-0.3.0.drv'.
error: 1 dependencies of derivation '/nix/store/ldj57acj61g6pv5r8vbvgw8f89dn76z3-review-shell.drv' failed to build
```
