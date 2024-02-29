From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deltatouch: init at 1.4.0
Date: Thu, 29 Feb 2024 13:54:25 +0000
Message-ID: <289642.rc1507621636@nixpkgs.nixlore.dev>
In-Reply-To: <289642.patch.1d093cb42658@nixpkgs.nixlore.dev>
References: <289642@nixpkgs.nixlore.dev> <289642.patch.1d093cb42658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289642#discussion_r1507621636
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deltatouch/package.nix b/pkgs/by-name/de/deltatouch/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +, qt5
> +, quirc
> +, lomiri
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "deltatouch";
> +  version = "unstable";

https://github.com/NixOS/nixpkgs/blob/9d64752753ec04998437b1a3ca57d27b66c47891/pkgs/README.md#package-naming

> - The `version` attribute *must* start with a digit e.g., `"0.3.1rc2"`.
> 
> - If a package is a commit from a repository without a version assigned, then the version attribute *should* be the latest upstream version preceding that commit, followed by `-unstable-` and the date of the (fetched) commit. The date must be in `"YYYY-MM-DD"` format.
> 
> Example: Given a project had its latest releases `2.2` in November 2021, and `3.0` in January 2022, a commit authored on March 15, 2022 for an upcoming bugfix release `2.2.1` would have `version = "2.2-unstable-2022-03-15"`.
> 
> - If a project has no suitable preceding releases - e.g., no versions at all, or an incompatible versioning / tagging schema - then the latest upstream version in the above schema should be `0`.
> 
> Example: Given a project that has no tags / released versions at all, or applies versionless tags like `latest` or `YYYY-MM-DD-Build`, a commit authored on March 15, 2022 would have `version = "0-unstable-2022-03-15"`.
