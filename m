From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tests.nixpkgs-check-by-name: Implement gradual empty arg check migration
Date: Fri, 15 Dec 2023 00:06:18 +0000
Message-ID: <272395.rc1427422292@nixpkgs.nixlore.dev>
In-Reply-To: <272395.rc1427008798@nixpkgs.nixlore.dev>
References: <272395@nixpkgs.nixlore.dev> <272395.rc1427008798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272395#discussion_r1427422292
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/main.rs b/pkgs/test/nixpkgs-check-by-name/src/main.rs
> @@ -103,15 +93,40 @@ pub fn check_nixpkgs<W: io::Write>(
> [...]
>          }
> -        Success(_) => Ok(true),
> +        Success(()) => Ok(true),
>      }
>  }
> 
> +/// Checks whether the pkgs/by-name structure in Nixpkgs is valid,
> +/// and returns to which degree it's valid for checks with increased strictness.

Now updated, hope this helps: https://github.com/NixOS/nixpkgs/pull/272395/commits/413dd9c03e37562c61cd89799e5eb8a88c7bb42a#diff-fc467c6e2889ff0305612175c09cd06401123d3d5e8b6cfd1e85bec22586197eL102-R104
