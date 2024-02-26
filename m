From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Better `pkgs/by-name` errors, minor fixes and improvements
Date: Mon, 26 Feb 2024 20:14:01 +0000
Message-ID: <290743.rc1503241184@nixpkgs.nixlore.dev>
In-Reply-To: <290743.patch.2e8d778994b4@nixpkgs.nixlore.dev>
References: <290743@nixpkgs.nixlore.dev> <290743.patch.2e8d778994b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290743#discussion_r1503241184
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/main.rs b/pkgs/test/nixpkgs-check-by-name/src/main.rs
> @@ -113,10 +142,9 @@ pub fn process<W: io::Write>(
>  /// This does not include ratchet checks, see ../README.md#ratchet-checks
>  /// Instead a `ratchet::Nixpkgs` value is returned, whose `compare` method allows performing the
>  /// ratchet check against another result.
> -pub fn check_nixpkgs<W: io::Write>(
> +pub fn check_nixpkgs(
>      nixpkgs_path: &Path,
>      keep_nix_path: bool,
> -    error_writer: &mut W,

Nice, glad to see this removed.
