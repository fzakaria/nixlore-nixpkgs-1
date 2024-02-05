From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Mon, 05 Feb 2024 00:04:19 +0000
Message-ID: <285089.rc1477510821@nixpkgs.nixlore.dev>
In-Reply-To: <285089.rc1477111942@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev> <285089.rc1477111942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477510821
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/references.rs b/pkgs/test/nixpkgs-check-by-name/src/references.rs
> @@ -1,23 +1,29 @@
> [...]
>      // The empty argument here is the subpath under the package directory to check
>      // An empty one means the package directory itself
> -    check_path(relative_package_dir, absolute_package_dir, Path::new("")).with_context(|| {
> +    check_path(
> +        nix_file_cache,
> +        relative_package_dir,
> +        absolute_package_dir,
> +        Path::new(""),

Expanding this, agree that this is a bit special and deserves a better comment :)
