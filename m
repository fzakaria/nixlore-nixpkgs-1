From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Sun, 04 Feb 2024 22:45:20 +0000
Message-ID: <285089.rc1477469931@nixpkgs.nixlore.dev>
In-Reply-To: <285089.rc1477106471@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev> <285089.rc1477106471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477469931
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/eval.rs b/pkgs/test/nixpkgs-check-by-name/src/eval.rs
> @@ -280,9 +335,10 @@ pub fn check_values(
>                      })
>                  }
>              };
> -            check_result.map(|value| (attribute_name.clone(), value))
> -        },
> -    ));
> +            Ok::<_, anyhow::Error>(check_result.map(|value| (attribute_name.clone(), value)))

Ah it works if I remove it now! The type inference struggled, I guess before I actually added any `Err` case :)
