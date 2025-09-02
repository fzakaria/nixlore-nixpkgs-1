From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: 9.2.6 -> 9.5.0
Date: Tue, 02 Sep 2025 20:46:47 +0000
Message-ID: <417613.rc2317138041@nixpkgs.nixlore.dev>
In-Reply-To: <417613.patch.1b069079496c@nixpkgs.nixlore.dev>
References: <417613@nixpkgs.nixlore.dev> <417613.patch.1b069079496c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417613#discussion_r2317138041
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
> @@ -1,145 +1,347 @@
> [...]
> +    laszip_2
> +    gdal
> +    pdal
> +    alembic
> +    imath
> +    c-blosc
> +    unixODBC
> +    postgresql

This added quite a few reverse dependencies to `postgresql` - which is something we'd like to avoid to lower rebuilds for these updates.

Given that it uses `libmysqlclient` below, I assume this only needs `libpq`, it should be tried with that instead.

Trying in #439715.
