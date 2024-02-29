From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Better `pkgs/by-name` errors, minor fixes and improvements
Date: Thu, 29 Feb 2024 21:50:45 +0000
Message-ID: <290743.rc1508233958@nixpkgs.nixlore.dev>
In-Reply-To: <290743.rc1503245040@nixpkgs.nixlore.dev>
References: <290743@nixpkgs.nixlore.dev> <290743.rc1503245040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290743#discussion_r1508233958
X-GitHub-Login: infinisil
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

Changing it to

> If the definition at the given location is not of the form `<attr> = callPackage <arg1> <arg2>;`, `Ok((None, String))` is returned, with `String` being the definition itself.
