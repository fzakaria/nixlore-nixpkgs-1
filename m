From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] `nixpkgs-check-by-name`: Intermediate error representation refactor
Date: Tue, 24 Oct 2023 18:08:24 +0000
Message-ID: <261939.rc1370622984@nixpkgs.nixlore.dev>
In-Reply-To: <261939.rc1369923839@nixpkgs.nixlore.dev>
References: <261939@nixpkgs.nixlore.dev> <261939.rc1369923839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261939#discussion_r1370622984
X-GitHub-Login: infinisil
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

Good point! I now removed this struct entirely, it wasn't necessary anymore anyways, but this is good to remember for the future.
