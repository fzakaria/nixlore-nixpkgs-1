From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Sat, 03 Feb 2024 17:55:57 +0000
Message-ID: <285089.rc1477105767@nixpkgs.nixlore.dev>
In-Reply-To: <285089.patch.37a54e3ad58b@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev> <285089.patch.37a54e3ad58b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477105767
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/Cargo.toml b/pkgs/test/nixpkgs-check-by-name/Cargo.toml
> @@ -14,6 +14,8 @@ anyhow = "1.0"
>  lazy_static = "1.4.0"
>  colored = "2.0.4"
>  itertools = "0.11.0"
> +rowan = "0.15.11"
> +indoc = "2.0.4"

For my notes: [indoc](https://crates.io/crates/indoc) is a procedural macro for indented string literals. The `indoc!()` macro takes a multiline string literal and un-indents it at compile time so the leftmost non-space character is in the first column.

I think this goes in dev-dependencies because it's a test-only dependency.
