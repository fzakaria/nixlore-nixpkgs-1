From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: migrate code generation to use JSON
Date: Tue, 23 Jul 2024 10:24:07 +0000
Message-ID: <328272.rc1687816349@nixpkgs.nixlore.dev>
In-Reply-To: <328272.rc1686495480@nixpkgs.nixlore.dev>
References: <328272@nixpkgs.nixlore.dev> <328272.rc1686495480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328272#discussion_r1687816349
X-GitHub-Login: jbedo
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

I guess it depends on the sorting you're trying to achive. If you sort brokenPkgs then it won't be consistent with past behaviour. It doesn't really make much difference, I'm fine with either way.
