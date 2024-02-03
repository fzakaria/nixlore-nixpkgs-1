From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Sat, 03 Feb 2024 17:58:14 +0000
Message-ID: <285089.rc1477106041@nixpkgs.nixlore.dev>
In-Reply-To: <285089.patch.474e7e704012@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev> <285089.patch.474e7e704012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477106041
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/eval.rs b/pkgs/test/nixpkgs-check-by-name/src/eval.rs
> @@ -1,7 +1,10 @@
>  use crate::nixpkgs_problem::NixpkgsProblem;
>  use crate::ratchet;
>  use crate::structure;
> +use crate::utils;
> +use crate::validation::ResultIteratorExt;

```suggestion
use crate::validation::ResultIteratorExt as _;
```
Because I think you don't actually use the name `ResultIteratorExt`.
