From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: migrate code generation to use JSON
Date: Mon, 22 Jul 2024 09:43:53 +0000
Message-ID: <328272.rc1686277260@nixpkgs.nixlore.dev>
In-Reply-To: <328272.patch.e352a923ef76@nixpkgs.nixlore.dev>
References: <328272@nixpkgs.nixlore.dev> <328272.patch.e352a923ef76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328272#discussion_r1686277260
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/generate-r-packages.R b/pkgs/development/r-modules/generate-r-packages.R
> @@ -71,44 +72,28 @@ formatPackage <- function(name, version, sha256, depends, imports, linkingTo) {
> [...]
> -cat("in with self; {\n")
> -cat(paste(nix, collapse="\n"), "\n", sep="")
> -cat(paste(broken, collapse="\n"), "\n", sep="")
> -cat("}\n")
> +escapedNames <- gsub(".", "_", sapply(pkgs$Package, escapeName), fixed=TRUE)
> +pkgs <- lapply(pkgs$Package, function(p) with(pkgs[p], formatPackage(Version, sha256, Depends, Imports, LinkingTo)))
> +names(pkgs) <- escapedNames
> +prettify(toJSON(c(pkgs, brokenPkgs)))

```suggestion
cat(toJSON(c(pkgs, brokenPkgs), pretty = TRUE))
```
I found the output of this looks better to me.
It puts every element of `depends` on the same line, which is favorable IMO.
