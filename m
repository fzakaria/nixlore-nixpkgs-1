From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytr: init at 0.1.9-unstable-2024-04-01
Date: Sun, 05 May 2024 19:26:09 +0000
Message-ID: <309342.rc1590394166@nixpkgs.nixlore.dev>
In-Reply-To: <309342.patch.cb24fd26dd1d@nixpkgs.nixlore.dev>
References: <309342@nixpkgs.nixlore.dev> <309342.patch.cb24fd26dd1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309342#discussion_r1590394166
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pytr/package.nix b/pkgs/by-name/py/pytr/package.nix
> @@ -0,0 +1,36 @@
> +{ lib
> +, python3
> +, fetchFromGitHub
> +}:
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "pytr";
> +  version = "2024-04-01-843ba36";

```suggestion
  version = "0.1.9-unstable-2024-04-01";
```

per https://github.com/NixOS/nixpkgs/tree/master/pkgs:
> - The version attribute must start with a digit e.g., "0.3.1rc2".
>
> - If a package is a commit from a repository without a version assigned, then the version attribute should be the latest upstream version preceding that commit, followed by -unstable- and the date of the (fetched) commit. The date must be in "YYYY-MM-DD" format.
>
> Example: Given a project had its latest releases 2.2 in November 2021, and 3.0 in January 2022, a commit authored on March 15, 2022 for an upcoming bugfix release 2.2.1 would have version = "2.2-unstable-2022-03-15".
>
>- If a project has no suitable preceding releases - e.g., no versions at all, or an incompatible versioning / tagging schema - then the latest upstream version in the above schema should be 0.
