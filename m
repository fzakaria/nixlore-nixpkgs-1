From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.google-cloud-bigquery: cleanup, fix
Date: Mon, 21 Apr 2025 14:01:13 +0000
Message-ID: <400528.rc2052421788@nixpkgs.nixlore.dev>
In-Reply-To: <400528.rc2052419946@nixpkgs.nixlore.dev>
References: <400528@nixpkgs.nixlore.dev> <400528.rc2052419946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400528#discussion_r2052421788
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbt-common/default.nix b/pkgs/development/python-modules/dbt-common/default.nix
> @@ -20,28 +19,18 @@
> [...]
> -    owner = "dbt-labs";
> -    repo = "dbt-common";
> -    # Unfortunately, upstream doesn't tag commits on GitHub, and the pypi source
> -    # doesn't include tests. TODO: Write an update script that will detect the
> -    # version from `dbt_common/__about__.py`.
> -    rev = "965ad815f0dd546678d2595a3010d81f344f8b73";
> -    hash = "sha256-63gWkETi52uOrO0FTPwM831UHECqcyCtb7wVHQuujnc=";
> +  # No tags on GitHub

I don't know, but when tags are not available upstream, we should simply use the Pypi version.
This package has no maintainer, so nobody will bother check the repo and manually update the `rev` attribute.
It is unfortunate, but we have to make a trade off here.
