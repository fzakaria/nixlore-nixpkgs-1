From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Sat, 03 Feb 2024 18:48:23 +0000
Message-ID: <285089.rc1477112287@nixpkgs.nixlore.dev>
In-Reply-To: <285089.patch.37a54e3ad58b@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev> <285089.patch.37a54e3ad58b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477112287
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/references.rs b/pkgs/test/nixpkgs-check-by-name/src/references.rs
> @@ -92,91 +106,88 @@ fn check_path(
> [...]
> -    if let Some(error) = root.errors().first() {
> +    let nix_file = match nix_file_cache.get(&path)? {
> +        Ok(nix_file) => nix_file,
> +        Err(error) =>
>          // NOTE: There's now another Nixpkgs CI check to make sure all changed Nix files parse
>          // correctly, though that uses mainline Nix instead of rnix, so it doesn't give the same
>          // errors. In the future we should unify these two checks, ideally moving the other CI
>          // check into this tool as well and checking for both mainline Nix and rnix.

Strong agree
