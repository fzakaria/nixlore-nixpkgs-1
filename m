From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Better `pkgs/by-name` errors, minor fixes and improvements
Date: Thu, 29 Feb 2024 20:57:30 +0000
Message-ID: <290743.rc1508185916@nixpkgs.nixlore.dev>
In-Reply-To: <290743.rc1503258930@nixpkgs.nixlore.dev>
References: <290743@nixpkgs.nixlore.dev> <290743.rc1503258930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290743#discussion_r1508185916
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/nixpkgs_problem.rs b/pkgs/test/nixpkgs-check-by-name/src/nixpkgs_problem.rs
> @@ -55,7 +90,7 @@ pub enum NixpkgsProblem {
>      UnresolvableSymlink {
>          relative_package_dir: PathBuf,
>          subpath: PathBuf,
> -        io_error: io::Error,
> +        io_error: String,

I changed this because I had to make `NixpkgsProblem` a `Clone`, because of this new use:

https://github.com/NixOS/nixpkgs/blob/64da6178bf10b92f57352d7d0cfca7eebbd527df/pkgs/test/nixpkgs-check-by-name/src/ratchet.rs#L129-L139

And I can't find a good way to avoid that just yet
