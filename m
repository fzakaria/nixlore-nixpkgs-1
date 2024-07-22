From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: migrate code generation to use JSON
Date: Mon, 22 Jul 2024 11:59:56 +0000
Message-ID: <328272.rc1686435087@nixpkgs.nixlore.dev>
In-Reply-To: <328272.patch.e352a923ef76@nixpkgs.nixlore.dev>
References: <328272@nixpkgs.nixlore.dev> <328272.patch.e352a923ef76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328272#discussion_r1686435087
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/generate-r-packages.R b/pkgs/development/r-modules/generate-r-packages.R
> @@ -31,10 +33,16 @@ knownPackages <- c(unique(do.call("rbind", knownPackages)$Package))
> [...]
> +    switch(name, "import" = "r_import", "assert" = "r_assert", name)
> +}
> +
>  nixPrefetch <- function(name, version) {
> -  prevV <- readFormatted$V2 == name & readFormatted$V4 == version
> -  if (sum(prevV) == 1)
> -    as.character(readFormatted$V6[ prevV ])
> +  escapedName <- gsub(".", "_", escapeName(name), fixed=TRUE)

```suggestion
  escapedName <- escapeName(name)
```
