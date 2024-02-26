From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Better `pkgs/by-name` errors, minor fixes and improvements
Date: Mon, 26 Feb 2024 20:16:37 +0000
Message-ID: <290743.rc1503245040@nixpkgs.nixlore.dev>
In-Reply-To: <290743.patch.5981aff2125b@nixpkgs.nixlore.dev>
References: <290743@nixpkgs.nixlore.dev> <290743.patch.5981aff2125b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290743#discussion_r1503245040
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs b/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs
> @@ -87,8 +86,9 @@ pub struct CallPackageArgumentInfo {
>  impl NixFile {
>      /// Returns information about callPackage arguments for an attribute at a specific line/column
>      /// index.
> -    /// If the location is not of the form `<attr> = callPackage <arg1> <arg2>;`, `None` is
> -    /// returned.
> +    /// If the location is not of the form `<attr> = callPackage <arg1> <arg2>;`, `Ok((None, String))` is
> +    /// returned, with String being how the definition looks like.

"how the definition looks" is imprecise. Could we word this a little more crisply?

(I haven't read  the impl at the time of this comment.)
