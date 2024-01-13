From: "mcdonc" <mcdonc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] doc: improve documentation for trivial text writing functions
Date: Sat, 13 Jan 2024 03:46:46 +0000
Message-ID: <277534.rc1451189682@nixpkgs.nixlore.dev>
In-Reply-To: <277534.rc1451164671@nixpkgs.nixlore.dev>
References: <277534@nixpkgs.nixlore.dev> <277534.rc1451164671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277534#discussion_r1451189682
X-GitHub-Login: mcdonc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
> @@ -58,24 +58,108 @@ Variant of `runCommand` that forces the derivation to be built locally, it is no
> [...]
>  
> -Here are a few examples:
> +These are useful for creating files from Nix expressions, which may be scripts or non-executable text files.
> +
> +Each of these functions will cause a derivation to be realized.  When you coerce the result of each of these functions to a string, it will evaluate to the *store path* of this derivation.
> +
> +:::: {.warning}
> +Some of these functions will put the resulting files within a directory inside the derivation output.  If you need to refer to the resulting files somewhere else in Nix code, remember to append the path to the file  For example:

Yeah.  I think this warning is appropriate to put here, because these functions are some of the first ones a new Nix user will start to use (to create shell scripts, etc), and although it's obvious to folks who've been using it a while, it's not obvious at all to someone using it for the first time what the string coercion of the results of these functions will be.
