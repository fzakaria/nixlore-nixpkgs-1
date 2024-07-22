From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: migrate code generation to use JSON
Date: Mon, 22 Jul 2024 09:58:26 +0000
Message-ID: <328272.rc1686296351@nixpkgs.nixlore.dev>
In-Reply-To: <328272.rc1686291678@nixpkgs.nixlore.dev>
References: <328272@nixpkgs.nixlore.dev> <328272.rc1686291678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328272#discussion_r1686296351
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/generate-r-packages.R b/pkgs/development/r-modules/generate-r-packages.R
> @@ -71,44 +72,28 @@ formatPackage <- function(name, version, sha256, depends, imports, linkingTo) {
> [...]
> -  str <- paste0(readFormatted[name], collapse='"')
> -  if(sum(grep("broken = true;", str)))
> -    return(str)
> -  write(paste("marked", name, "as broken"), stderr())
> -  gsub("};$", "broken = true; };", str)
> -}
> -broken <- lapply(setdiff(readFormatted[[2]], pkgs[[1]]), markBroken)
> +brokenPkgs <- lapply(readFormatted[setdiff(names(readFormatted), pkgs$Packages)], function(p)

Though, `names(readFormatted)` is alread escaped, so we should probably use `escapedNames` here
