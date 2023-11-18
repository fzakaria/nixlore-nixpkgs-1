From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix long error messages in nix-instantiate
Date: Sat, 18 Nov 2023 20:41:57 +0000
Message-ID: <267048.rc1398269296@nixpkgs.nixlore.dev>
In-Reply-To: <267048.rc1398002190@nixpkgs.nixlore.dev>
References: <267048@nixpkgs.nixlore.dev> <267048.rc1398002190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267048#discussion_r1398269296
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

I assume you meant to reply to https://github.com/NixOS/nixpkgs/pull/267048#discussion_r1397972977

We only need it in the store so that the result can always find it without problems. It can't be a local (non-store) file there, since there's no guarantees about what the local filesystem looks like when the result is run.

But during development, we _do_ know the local filesystem, there's always going to be a `./src/eval.nix` file relative to the project root, so we can just use that instead. Does that make sense?
