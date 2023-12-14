From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tests.nixpkgs-check-by-name: Implement gradual empty arg check migration
Date: Thu, 14 Dec 2023 20:24:41 +0000
Message-ID: <272395.rc1427234302@nixpkgs.nixlore.dev>
In-Reply-To: <272395.rc1427002723@nixpkgs.nixlore.dev>
References: <272395@nixpkgs.nixlore.dev> <272395.rc1427002723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272395#discussion_r1427234302
X-GitHub-Login: 9999years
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

It could even be `impl IntoIterator<Item = impl AsRef<Path>>` to be really general, since all you do with this value is iterate over it.
