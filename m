From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tests.nixpkgs-check-by-name: Implement gradual empty arg check migration
Date: Thu, 14 Dec 2023 20:26:30 +0000
Message-ID: <272395.rc1427235789@nixpkgs.nixlore.dev>
In-Reply-To: <272395.rc1427004809@nixpkgs.nixlore.dev>
References: <272395@nixpkgs.nixlore.dev> <272395.rc1427004809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272395#discussion_r1427235789
X-GitHub-Login: 9999years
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

Yeah I would also lean towards splitting this up.
