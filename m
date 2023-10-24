From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] `nixpkgs-check-by-name`: Intermediate error representation refactor
Date: Tue, 24 Oct 2023 18:07:40 +0000
Message-ID: <261939.rc1370620305@nixpkgs.nixlore.dev>
In-Reply-To: <261939.rc1369888691@nixpkgs.nixlore.dev>
References: <261939@nixpkgs.nixlore.dev> <261939.rc1369888691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261939#discussion_r1370620305
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/check_result.rs b/pkgs/test/nixpkgs-check-by-name/src/check_result.rs
> @@ -0,0 +1,74 @@
> [...]
> +///   Such failures are not caused by the files in Nixpkgs.
> +///   This hints at a bug in the code or a problem with the deployment.
> +/// - Ok(Left(Vec<NixpkgsProblem>)): A non-fatal problem with the Nixpkgs files.
> +///   Further checks can be run even with this result type.
> +///   Such problems can be fixed by changing the Nixpkgs files.
> +/// - Ok(Right(A)): A successful (potentially intermediate) result with an arbitrary value.
> +///   No fatal errors have occurred and no problems have been found with Nixpkgs.
> +pub type CheckResult<A> = anyhow::Result<Either<Vec<NixpkgsProblem>, A>>;

For others: I paired with @whentze today, where we concluded that this doesn't work out very well, in short, the `Result` type is made for early exits, but in our case `Err(NonFatal(_))` should _not_ exit early, which makes the code rather complicated.

Instead we ended up going for:
- A new type `Validation` (leaning onto Haskell's [`Validation`](https://hackage.haskell.org/package/validation-1.1.3/docs/Data-Validation.html), which inspired this in the first place) instead of `Either`
- Handling `Result`'s as they happen in the checks using `?`, so this complexity is not in the `Validation` functions

There are now somewhat ugly `Ok(...)`'s wrapping parts of the code, but it's not terrible imo :)
