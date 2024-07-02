From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] talecast: init at 0.1.39
Date: Tue, 02 Jul 2024 15:18:27 +0000
Message-ID: <321113.rc1662735452@nixpkgs.nixlore.dev>
In-Reply-To: <321113.patch.f16cfed8251c@nixpkgs.nixlore.dev>
References: <321113@nixpkgs.nixlore.dev> <321113.patch.f16cfed8251c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321113#discussion_r1662735452
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/talecast/package.nix b/pkgs/by-name/ta/talecast/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  rustPlatform,
> +  pkg-config,
> +  openssl,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "talecast";
> +  version = "0.1.39";

```suggestion
  version = "0.1.20-unstable-2024-05-21";
```

per [`pkgs/CONTRIBUTING.md`](https://github.com/NixOS/nixpkgs/tree/0aeab749216e4c073cece5d34bc01b79e717c3e0/pkgs#package-naming)

> There are a few naming guidelines:
>
> - The pname attribute should be identical to the upstream package name.
>
> - The pname and the version attribute must not contain uppercase letters — e.g., "mplayer" instead of "MPlayer".
>
> - The version attribute must start with a digit e.g., "0.3.1rc2".
>
> - If a package is a commit from a repository without a version assigned, then the version attribute should be the latest upstream version preceding that commit, followed by -unstable- and the date of the (fetched) commit. The date must be in "YYYY-MM-DD" format.
>
> Example: Given a project had its latest releases 2.2 in November 2021, and 3.0 in January 2022, a commit authored on March 15, 2022 for an upcoming bugfix release 2.2.1 would have version = "2.2-unstable-2022-03-15".

as the last tag was 0.1.20 and the selected commit was made on 2024-05-21, this should be the version identifier
