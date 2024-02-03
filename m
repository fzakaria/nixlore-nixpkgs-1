From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Sat, 03 Feb 2024 17:59:11 +0000
Message-ID: <285089.rc1477106112@nixpkgs.nixlore.dev>
In-Reply-To: <285089.patch.474e7e704012@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev> <285089.patch.474e7e704012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477106112
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/eval.rs b/pkgs/test/nixpkgs-check-by-name/src/eval.rs
> @@ -184,17 +197,56 @@ pub fn check_values(
> [...]
> +                                ),
> +                            Ok(nix_file) =>
> +                                match nix_file.call_package_argument_info_at(
> +                                    location.line,
> +                                    location.column,
> +                                    nixpkgs_path,
> +                                )? {
> +                                    None => Success(NonApplicable),

What's this `None` case mean?
