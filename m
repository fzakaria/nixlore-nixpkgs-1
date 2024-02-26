From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Better `pkgs/by-name` errors, minor fixes and improvements
Date: Mon, 26 Feb 2024 20:19:32 +0000
Message-ID: <290743.rc1503248970@nixpkgs.nixlore.dev>
In-Reply-To: <290743.patch.5981aff2125b@nixpkgs.nixlore.dev>
References: <290743@nixpkgs.nixlore.dev> <290743.patch.5981aff2125b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290743#discussion_r1503248970
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs b/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs
> @@ -119,19 +122,24 @@ impl NixFile {
> [...]
> 
>      // Internal function mainly to make it independently testable
>      fn attrpath_value_at(
>          &self,
>          line: usize,
>          column: usize,
> -    ) -> anyhow::Result<Option<ast::AttrpathValue>> {
> +    ) -> anyhow::Result<Result<ast::AttrpathValue, String>> {

`anyhow::Result<Result<...>>` looks really smelly to me. I'd rather introduce an enum above to wrap this rather than re-using either `Option` or `Result`. Or use [`itertools::Either`](https://docs.rs/itertools/latest/itertools/enum.Either.html)...
