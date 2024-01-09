From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] check-by-name: Refactor to prepare for enforcing `pkgs/by-name`, make `--base` required
Date: Tue, 09 Jan 2024 21:39:19 +0000
Message-ID: <278805.rc1446643444@nixpkgs.nixlore.dev>
In-Reply-To: <278805.rc1444952001@nixpkgs.nixlore.dev>
References: <278805@nixpkgs.nixlore.dev> <278805.rc1444952001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278805#discussion_r1446643444
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/eval.rs b/pkgs/test/nixpkgs-check-by-name/src/eval.rs
> @@ -103,74 +118,88 @@ pub fn check_values(
> [...]
> +            use CallPackageVariant::*;
> +
> +            let check_result = match attribute_value {
> +                Missing => NixpkgsProblem::UndefinedAttr {
> +                    relative_package_file: relative_package_file.clone(),
> +                    package_name: attribute_name.clone(),
> +                }
> +                .into(),

> Not entirely because in some cases there won't be an error.

Agreed. I took a swing at this (PR not sent out) and ran into the same thing. There's some fine tuning that could be done for sure but I think the trait-based approach I suggested isn't right.
