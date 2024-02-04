From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Sun, 04 Feb 2024 23:44:51 +0000
Message-ID: <285089.rc1477504147@nixpkgs.nixlore.dev>
In-Reply-To: <285089.rc1477110565@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev> <285089.rc1477110565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477504147
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs b/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs
> @@ -0,0 +1,508 @@
> [...]
> +                } else {
> +                    // Here it's something like `foo = self."callPackage" /test.nix {}`
> +                    // which we're not gonna bother with
> +                    return Ok(None);
> +                }
> +            }
> +            // Any other expression we're not gonna treat as callPackage
> +            _ => return Ok(None),

Yeah this is pretty big, it's all the different AST variants: https://docs.rs/rnix/latest/rnix/ast/enum.Expr.html
