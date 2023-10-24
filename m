From: "whentze" <whentze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] `nixpkgs-check-by-name`: Intermediate error representation refactor
Date: Tue, 24 Oct 2023 09:40:51 +0000
Message-ID: <261939.rc1369888691@nixpkgs.nixlore.dev>
In-Reply-To: <261939.patch.82e708c19230@nixpkgs.nixlore.dev>
References: <261939@nixpkgs.nixlore.dev> <261939.patch.82e708c19230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261939#discussion_r1369888691
X-GitHub-Login: whentze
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

This works, but is a bit clumsy I feel. You have the `Either` that is documented nicely here but the meaning of left/right is lost at all the usage sites, and you have something that is ostensibly an error case in your `Ok` variant, which in turn begets the custom utility functions like `map` and `ok` below.

Potential alternative: Make a new Error type like
```rs
enum CheckError {
  Fatal(anyhow::Error),
  NonFatal(Vec<NixpkgsProblem>),
}
```
then implement `From<anyhow::Error>` for it so you get to keep using `?` ergonomically.
Your `CheckResult` would then just be `Result<CheckError>`, and you can use the regular `map` and `Ok` from vanilla `Result`.
