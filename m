From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages.{Rhtslib,h2o,rmarkdown,tesseract}: use --replace-fail; rPackages.proj4: remove substitution; rPackages.sparklyr: improve onLoad logic
Date: Wed, 18 Jun 2025 06:57:33 +0000
Message-ID: <417578.c2982926011@nixpkgs.nixlore.dev>
In-Reply-To: <417578@nixpkgs.nixlore.dev>
References: <417578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417578#issuecomment-2982926011
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For sparkly the onLoad hook seems to have been removed entirely, so we can just append our own (the following) to the end of zzz.r:
```
.onLoad <- function(...) {
          Sys.setenv("SPARK_HOME" = Sys.getenv("SPARK_HOME", unset = "${pkgs.python3Packages.pyspark}/${pkgs.python3Packages.python.sitePackages}/pyspark"))
          Sys.setenv("JAVA_HOME" = Sys.getenv("JAVA_HOME", unset = "${pkgs.jdk}"))
}
```
