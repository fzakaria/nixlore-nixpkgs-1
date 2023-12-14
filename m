From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tests.nixpkgs-check-by-name: Implement gradual empty arg check migration
Date: Thu, 14 Dec 2023 17:11:14 +0000
Message-ID: <272395.rc1427006947@nixpkgs.nixlore.dev>
In-Reply-To: <272395.patch.74e8b38dbe80@nixpkgs.nixlore.dev>
References: <272395@nixpkgs.nixlore.dev> <272395.patch.74e8b38dbe80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272395#discussion_r1427006947
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/main.rs b/pkgs/test/nixpkgs-check-by-name/src/main.rs
> @@ -103,15 +93,40 @@ pub fn check_nixpkgs<W: io::Write>(
> [...]
> +            nixpkgs_path.display()
> +        ))?;
> +
> +        if !nixpkgs_path.join(utils::BASE_SUBPATH).exists() {
> +            eprintln!(
> +                "Given Nixpkgs path does not contain a {} subdirectory, no check necessary.",
> +                utils::BASE_SUBPATH
> +            );

I think this wants to accept an error_writer, rather than just directly doing an `eprintln!`. The caller has one.
