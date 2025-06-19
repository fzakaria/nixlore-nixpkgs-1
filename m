From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages.{Rhtslib,h2o,rmarkdown,tesseract}: use --replace-fail; rPackages.proj4: remove substitution; rPackages.sparklyr: improve onLoad logic
Date: Thu, 19 Jun 2025 06:45:17 +0000
Message-ID: <417578.rc2156261897@nixpkgs.nixlore.dev>
In-Reply-To: <417578.patch.0d8030ace63f@nixpkgs.nixlore.dev>
References: <417578@nixpkgs.nixlore.dev> <417578.patch.0d8030ace63f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417578#discussion_r2156261897
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -2572,11 +2572,17 @@ let
> [...]
> -          --replace ".onLoad <- function(...) {" \
> -            ".onLoad <- function(...) {
> -          Sys.setenv(\"SPARK_HOME\" = Sys.getenv(\"SPARK_HOME\", unset = \"${pkgs.python3Packages.pyspark}/${pkgs.python3Packages.python.sitePackages}/pyspark\"))
> -          Sys.setenv(\"JAVA_HOME\" = Sys.getenv(\"JAVA_HOME\", unset = \"${pkgs.jdk}\"))"
> +        if grep "onLoad" R/zzz.R; then
> +          echo "onLoad is already present, patch needs to be updated!"
> +          exit 1
> +        fi

I added this safety net so that in case there's already an .onLoad defined in the file, we would not accidentally override it silently.

If upstream re-adds the onLoad function, then we can move back to the previous substituteInPlace method.
