From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Mon, 05 Feb 2024 00:39:25 +0000
Message-ID: <285089.rc1477523757@nixpkgs.nixlore.dev>
In-Reply-To: <285089.rc1477105629@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev> <285089.rc1477105629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477523757
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/eval.rs b/pkgs/test/nixpkgs-check-by-name/src/eval.rs
> @@ -184,17 +197,56 @@ pub fn check_values(
> [...]
> +                                                Success(Loose(call_package_argument_info))
> +                                            }
> +                                        } else {
> +                                            Success(Loose(call_package_argument_info))
> +                                        }
> +                                    },
> +                                },
> +                        },

Now refactored this function by adding two new functions to handle the by-name and non-by-name cases separately :)
