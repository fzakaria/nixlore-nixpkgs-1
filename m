From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Better `pkgs/by-name` errors, minor fixes and improvements
Date: Mon, 26 Feb 2024 20:28:30 +0000
Message-ID: <290743.rc1503258210@nixpkgs.nixlore.dev>
In-Reply-To: <290743.patch.5981aff2125b@nixpkgs.nixlore.dev>
References: <290743@nixpkgs.nixlore.dev> <290743.patch.5981aff2125b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290743#discussion_r1503258210
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/references.rs b/pkgs/test/nixpkgs-check-by-name/src/references.rs
> @@ -66,7 +66,7 @@ fn check_path(
>              Err(io_error) => NixpkgsProblem::UnresolvableSymlink {
>                  relative_package_dir: relative_package_dir.to_path_buf(),
>                  subpath: subpath.to_path_buf(),
> -                io_error,
> +                io_error: io_error.to_string(),

Hmm, I preferred delaying this resolution. Interested in why you chose to turn this into a string here.
