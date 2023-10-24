From: "whentze" <whentze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] `nixpkgs-check-by-name`: Intermediate error representation refactor
Date: Tue, 24 Oct 2023 10:10:11 +0000
Message-ID: <261939.rc1369923839@nixpkgs.nixlore.dev>
In-Reply-To: <261939.patch.7753969628f2@nixpkgs.nixlore.dev>
References: <261939@nixpkgs.nixlore.dev> <261939.patch.7753969628f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261939#discussion_r1369923839
X-GitHub-Login: whentze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/references.rs b/pkgs/test/nixpkgs-check-by-name/src/references.rs
> @@ -1,17 +1,17 @@
> [...]
> 
>  /// Small helper so we don't need to pass in the same arguments to all functions
> -struct PackageContext<'a, W: io::Write> {
> -    error_writer: &'a mut ErrorWriter<W>,
> +struct PackageContext<'a> {
>      /// The package directory relative to Nixpkgs, such as `pkgs/by-name/fo/foo`
>      relative_package_dir: &'a PathBuf,
>      /// The absolute package directory

You didn't touch this in this PR, but it causes the new code below to be somewhat needlessly verbose:

It is almost always a bad idea to have `&` to the owned versions of sequences, e.g. `&Vec<T>`, `&String`, `&PathBuf`.
You don't get any extra powers over just using the borrowed version, i.e. `&[T]`, `&str`, `&Path`, because you still can't mutate/move the thing. You still need to drag that lifetime parameter around, and you have a double indirection (in terms of pointers) when a single one would've sufficed.
And as you see in the code below, you now need some extra verbosity to turn `&Path` into `&PathBuf` at various points.

I'd suggest restricting yourself to using only `PathBuf` and `&'a Path`.
