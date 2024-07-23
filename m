From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: migrate code generation to use JSON
Date: Tue, 23 Jul 2024 10:06:52 +0000
Message-ID: <328272.rc1687794757@nixpkgs.nixlore.dev>
In-Reply-To: <328272.rc1686495480@nixpkgs.nixlore.dev>
References: <328272@nixpkgs.nixlore.dev> <328272.rc1686495480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328272#discussion_r1687794757
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/generate-r-packages.R b/pkgs/development/r-modules/generate-r-packages.R
> @@ -67,48 +69,36 @@ formatPackage <- function(name, version, sha256, depends, imports, linkingTo) {
> [...]
> +       version=unbox(p$version),
> +       sha256=unbox(p$sha256),
> +       depends=p$depends,
> +       broken=unbox(T)))
> +
> +# TODO: discuss ordering
> +pkgs <- pkgs[order(names(pkgs))]
> +brokenPkgs <- brokenPkgs[order(names(brokenPkgs))]

`brokenPkgs` is not sorted by default, because it keeps the order of the elements of `prevPkgs`, which is just the previous non-broken and broken packages appended together, which were sorted separately.
This means that sorting `brokenPkgs` is absolutely needed.
