From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tests.nixpkgs-check-by-name: Implement gradual empty arg check migration
Date: Thu, 14 Dec 2023 17:09:24 +0000
Message-ID: <272395.rc1427004809@nixpkgs.nixlore.dev>
In-Reply-To: <272395.patch.79618ff8cbfb@nixpkgs.nixlore.dev>
References: <272395@nixpkgs.nixlore.dev> <272395.patch.79618ff8cbfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272395#discussion_r1427004809
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/eval.rs b/pkgs/test/nixpkgs-check-by-name/src/eval.rs
> @@ -110,54 +109,67 @@ pub fn check_values(
> [...]
>                          relative_package_file: relative_package_file.clone(),
>                          package_name: package_name.clone(),
>                      }
> -                    .into()
> -                } else {
> -                    Success(())
> -                }
> +                    .into(),

The current organization isn't bad at all and I would definitely accept it.

You could make a method on `NixpkgsProblem` for each condition that will be tested here, accepting whatever parameters are needed, and returning `Option<Self>` if the condition actually occured. That would make `check_values` look super sleek by sequencing together all the various checks, rather than bulky due to having the checks inlined.
