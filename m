From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix long error messages in nix-instantiate
Date: Fri, 17 Nov 2023 23:59:33 +0000
Message-ID: <267048.rc1398002190@nixpkgs.nixlore.dev>
In-Reply-To: <267048.patch.ca97497bfdd7@nixpkgs.nixlore.dev>
References: <267048@nixpkgs.nixlore.dev> <267048.patch.ca97497bfdd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267048#discussion_r1398002190
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/eval.rs b/pkgs/test/nixpkgs-check-by-name/src/eval.rs
> @@ -60,9 +58,9 @@ pub fn check_values(
>          attrs_file_path.display()
>      ))?;
>  
> +    let expr_path = std::env::var("NIX_CHECK_BY_NAME_EXPR_PATH")?;

It looks like by default the error doesn't tell you which env var it is that it fails to read (and it looks like that's [not trivial to fix](https://github.com/rust-lang/rust/pull/76536) on the Rust side). So we should add some extra context ourselves:

```suggestion
    let expr_path = std::env::var("NIX_CHECK_BY_NAME_EXPR_PATH")
        .context("Could not get environment variable NIX_CHECK_BY_NAME_EXPR_PATH")?;
```
