From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radiance: init at 5.4
Date: Thu, 02 May 2024 14:42:47 +0000
Message-ID: <307683.rc1587758820@nixpkgs.nixlore.dev>
In-Reply-To: <307683.rc1585513133@nixpkgs.nixlore.dev>
References: <307683@nixpkgs.nixlore.dev> <307683.rc1585513133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307683#discussion_r1587758820
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radiance/package.nix b/pkgs/by-name/ra/radiance/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "radiance";
> +  version = "5.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "LBNL-ETA";
> +    repo = pname;
> +    rev = "3be7601c";

If it's an easy fix, I'd try working around compilation errors on the stable release. At the same I'd ask upstream for a stable release, especially as there have been frequent pre-release for quite some time.
I find one of the pre-releases also acceptable, but make the package version something like `6.0a-unstable-2024-02-29`.

> Example: Given a project had its latest releases 2.2 in November 2021, and 3.0 in January 2022, a commit authored on March 15, 2022 for an upcoming bugfix release 2.2.1 would have version = "2.2-unstable-2022-03-15".

— See subsection [**Package naming** in section **Conventions** in `pkgs/README.md`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming) for details
