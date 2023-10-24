From: "whentze" <whentze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] `nixpkgs-check-by-name`: Intermediate error representation refactor
Date: Tue, 24 Oct 2023 09:56:53 +0000
Message-ID: <261939.rc1369908434@nixpkgs.nixlore.dev>
In-Reply-To: <261939.patch.82e708c19230@nixpkgs.nixlore.dev>
References: <261939@nixpkgs.nixlore.dev> <261939.patch.82e708c19230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261939#discussion_r1369908434
X-GitHub-Login: whentze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/check_result.rs b/pkgs/test/nixpkgs-check-by-name/src/check_result.rs
> @@ -0,0 +1,74 @@
> [...]
> +}
> +
> +impl NixpkgsProblem {
> +    /// Create a `CheckResult<A>` from a single check problem
> +    pub fn into_result<A>(self) -> CheckResult<A> {
> +        Ok(Left(vec![self]))
> +    }
> +}

Same here, if you use vanilla `Result` you can `impl From<NixpkgsProblem> for CheckError` and get to use `?`.
