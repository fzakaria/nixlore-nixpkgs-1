From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildNpmPackage: add gitDepsLockfiles parameter
Date: Wed, 09 Apr 2025 14:22:24 +0000
Message-ID: <397116.rc2035490682@nixpkgs.nixlore.dev>
In-Reply-To: <397116.patch.50059ef364b7@nixpkgs.nixlore.dev>
References: <397116@nixpkgs.nixlore.dev> <397116.patch.50059ef364b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397116#discussion_r2035490682
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-npm-deps/src/parse/mod.rs b/pkgs/build-support/node/fetch-npm-deps/src/parse/mod.rs
> @@ -42,16 +43,19 @@ pub fn lockfile(
> [...]
> -            Specifics::Git { workdir } => workdir,
> -            Specifics::Registry { .. } => unimplemented!(),
> +        let Specifics::Git {
> +            workdir,
> +            lockfile_path,
> +        } = &pkg.specifics
> +        else {
> +            unimplemented!()

Nit: I know it's what was there before this patch, but semantically this looks like `unreachable!` rather than `unimplemented!`.
