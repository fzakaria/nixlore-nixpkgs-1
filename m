From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: migrate code generation to use JSON
Date: Tue, 23 Jul 2024 09:49:03 +0000
Message-ID: <328272.rc1687770307@nixpkgs.nixlore.dev>
In-Reply-To: <328272.rc1686495480@nixpkgs.nixlore.dev>
References: <328272@nixpkgs.nixlore.dev> <328272.rc1686495480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328272#discussion_r1687770307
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

When `pkgs` is still a data table the original script tries to sort it.
And I found that the line that's supposed to do is a noop: `pkgs <- pkgs[order(Package)]`
This is probably because the original table's ordering somehow overrides the result's ordering.

However if I change this over to `pkgs <- pkgs[order(Package)]` then it actually returns a table that has its rows ordered according to the current locale.
