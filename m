From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: migrate code generation to use JSON
Date: Mon, 22 Jul 2024 12:00:54 +0000
Message-ID: <328272.rc1686436211@nixpkgs.nixlore.dev>
In-Reply-To: <328272.patch.e352a923ef76@nixpkgs.nixlore.dev>
References: <328272@nixpkgs.nixlore.dev> <328272.patch.e352a923ef76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328272#discussion_r1686436211
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/generate-r-packages.R b/pkgs/development/r-modules/generate-r-packages.R
> @@ -71,44 +74,29 @@ formatPackage <- function(name, version, sha256, depends, imports, linkingTo) {
> [...]
>  pkgs <- pkgs[order(Package)]
> 
>  write(paste("updating", mirrorType, "packages"), stderr())
>  pkgs$sha256 <- parApply(cl, pkgs, 1, function(p) nixPrefetch(p[1], p[2]))
> -nix <- apply(pkgs, 1, function(p) formatPackage(p[1], p[2], p[18], p[4], p[5], p[6]))
> -write("done", stderr())
> +
> +escapedNames <- gsub(".", "_", sapply(pkgs$Package, escapeName), fixed=TRUE)

```suggestion
escapedNames <- sapply(pkgs$Package, escapeName)
```
