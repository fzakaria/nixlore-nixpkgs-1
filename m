From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Better `pkgs/by-name` errors, minor fixes and improvements
Date: Mon, 26 Feb 2024 17:41:53 +0000
Message-ID: <290743.rc1503053633@nixpkgs.nixlore.dev>
In-Reply-To: <290743.patch.5981aff2125b@nixpkgs.nixlore.dev>
References: <290743@nixpkgs.nixlore.dev> <290743.patch.5981aff2125b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290743#discussion_r1503053633
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/eval.rs b/pkgs/test/nixpkgs-check-by-name/src/eval.rs
> @@ -276,51 +292,86 @@ fn by_name(
> [...]
> +                                                file: relative_file,
> +                                                line: location.line,
> +                                                column: location.column,
> +                                                definition,
> +                                            })
> +                                        } else {
> +                                            Tight
> +                                        })

This case isn't clear to me (and the indentation is starting to get out of control 😬 )

Might be helped by 
1. Changing the sense of `path == relative_package_file` to `path != relative_package_file` and commenting the `Tight` bound as to why it's `Tight`.
2. Putting the `if syntactic_call_package.empty_arg` check into the `else` case so it goes down an indentation level.
3. Finally putting the remaining case into its own block and commenting as to why it's `Tight`.
