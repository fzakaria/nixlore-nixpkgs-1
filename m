From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tenere: init at 0.11.2
Date: Mon, 09 Dec 2024 22:51:49 +0000
Message-ID: <363556.rc1876873949@nixpkgs.nixlore.dev>
In-Reply-To: <363556.patch.f6e3bac0a018@nixpkgs.nixlore.dev>
References: <363556@nixpkgs.nixlore.dev> <363556.patch.f6e3bac0a018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363556#discussion_r1876873949
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tenere/package.nix b/pkgs/by-name/te/tenere/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  rustPlatform,
> +  fetchFromGitHub,
> +  makeWrapper,
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "tenere";
> +  rev = "0f3181a";
> +  version = "0.11.2-${rev}";

From our [versioning guidelines](https://github.com/NixOS/nixpkgs/blob/6b37f91a864cc26d7d80ddf8c61777f0d617d30e/pkgs/README.md#versioning):

> - If a package is a commit from a repository without a version assigned, then the version attribute should be the latest upstream version preceding that commit, followed by -unstable- and the date of the (fetched) commit. The date must be in "YYYY-MM-DD" format.
> 
> Example: Given a project had its latest releases 2.2 in November 2021 and 3.0 in January 2022, a commit authored on March 15, 2022 for an upcoming bugfix release 2.2.1 would have version = "2.2-unstable-2022-03-15".

In this case it should be `0.11.2-unstable-2024-12-05`
