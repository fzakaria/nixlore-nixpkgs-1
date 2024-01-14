From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kanidm
Date: Sun, 14 Jan 2024 21:26:38 +0000
Message-ID: <281018.c1891076984@nixpkgs.nixlore.dev>
In-Reply-To: <281018@nixpkgs.nixlore.dev>
References: <281018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281018#issuecomment-1891076984
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like maybe rust is now erroring on warnings?

```
error: unused import: `implementation::*`
  --> unix_integration/nss_kanidm/src/lib.rs:24:9
   |
24 | pub use implementation::*;
   |         ^^^^^^^^^^^^^^^^^
   |
note: the lint level is defined here
  --> unix_integration/nss_kanidm/src/lib.rs:1:9
   |
1  | #![deny(warnings)]
   |         ^^^^^^^^
   = note: `#[deny(unused_imports)]` implied by `#[deny(warnings)]`
```
