From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: migrate code generation to use JSON
Date: Mon, 22 Jul 2024 12:39:24 +0000
Message-ID: <328272.rc1686482361@nixpkgs.nixlore.dev>
In-Reply-To: <328272.rc1686435793@nixpkgs.nixlore.dev>
References: <328272@nixpkgs.nixlore.dev> <328272.rc1686435793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328272#discussion_r1686482361
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/generate-r-packages.R b/pkgs/development/r-modules/generate-r-packages.R
> @@ -71,44 +74,29 @@ formatPackage <- function(name, version, sha256, depends, imports, linkingTo) {
>      depends <- depends[depends %in% knownPackages]
>      depends <- lapply(depends, escapeName)
>      depends <- paste(depends)
> -    depends <- paste(sort(unique(depends)), collapse=" ")
> -    paste0("  ", attr, " = derive2 { name=\"", name, "\"; version=\"", version, "\"; sha256=\"", sha256, "\"; depends=[", depends, "]; };")
> +    depends <- sort(unique(depends))
> +    list(name=unbox(name), version=unbox(version), sha256=unbox(sha256), depends=depends)

Why should `name` be removed? Should we just always use the escaped name, even in the builder?
