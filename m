From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tests.nixpkgs-check-by-name: Implement gradual empty arg check migration
Date: Fri, 15 Dec 2023 00:07:53 +0000
Message-ID: <272395.rc1427422958@nixpkgs.nixlore.dev>
In-Reply-To: <272395.rc1427004809@nixpkgs.nixlore.dev>
References: <272395@nixpkgs.nixlore.dev> <272395.rc1427004809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272395#discussion_r1427422958
X-GitHub-Login: infinisil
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

Sounds like an interesting idea, though I'd like to defer that to a future PR, since it will touch a bunch more parts of the code.
