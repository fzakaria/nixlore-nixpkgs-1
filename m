From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: migrate code generation to use JSON
Date: Mon, 22 Jul 2024 11:59:37 +0000
Message-ID: <328272.rc1686434680@nixpkgs.nixlore.dev>
In-Reply-To: <328272.patch.e352a923ef76@nixpkgs.nixlore.dev>
References: <328272@nixpkgs.nixlore.dev> <328272.patch.e352a923ef76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328272#discussion_r1686434680
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/generate-r-packages.R b/pkgs/development/r-modules/generate-r-packages.R
> @@ -31,10 +33,16 @@ knownPackages <- c(unique(do.call("rbind", knownPackages)$Package))
>  knownPackages <- sapply(knownPackages, gsub, pattern=".", replacement="_", fixed=TRUE)
> 
>  mirrorUrl <- mirrorUrls[mirrorType][[1]]
> +
> +escapeName <- function(name) {
> +    switch(name, "import" = "r_import", "assert" = "r_assert", name)

```suggestion
    gsub(".", "_", switch(name, "import" = "r_import", "assert" = "r_assert", name), fixed=TRUE)
```
