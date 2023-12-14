From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tests.nixpkgs-check-by-name: Implement gradual empty arg check migration
Date: Thu, 14 Dec 2023 17:07:37 +0000
Message-ID: <272395.rc1427002723@nixpkgs.nixlore.dev>
In-Reply-To: <272395.patch.79618ff8cbfb@nixpkgs.nixlore.dev>
References: <272395@nixpkgs.nixlore.dev> <272395.patch.79618ff8cbfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272395#discussion_r1427002723
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/eval.rs b/pkgs/test/nixpkgs-check-by-name/src/eval.rs
> @@ -39,11 +39,10 @@ enum AttributeVariant {
> [...]
>  /// See the `eval.nix` file for how this is achieved on the Nix side
>  pub fn check_values(
> -    version: Version,
>      nixpkgs_path: &Path,
>      package_names: Vec<String>,
> -    eval_accessible_paths: Vec<&Path>,
> -) -> validation::Result<()> {
> +    eval_accessible_paths: &Vec<&Path>,

One "rusty" nit is to have the various things accepting `&Vec<Something>` accept instead the slice `&[Something]`. That's both lower power and more general. `&Vec<T>` automatically [Derefs to `&[T]`](https://doc.rust-lang.org/std/vec/struct.Vec.html#impl-Deref-for-Vec%3CT,+A%3E).
