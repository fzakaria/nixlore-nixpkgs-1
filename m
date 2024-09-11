From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.RPostgres: add postgresql to nativeBuildInputs
Date: Wed, 11 Sep 2024 20:37:27 +0000
Message-ID: <341226.c2344656875@nixpkgs.nixlore.dev>
In-Reply-To: <341226@nixpkgs.nixlore.dev>
References: <341226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341226#issuecomment-2344656875
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can't find a running database locally, but you can spin up your own. AFAIK there's no way to run NixOS services in a default.nix shell unless you're using something like devenv. It'd be nice if that was built-in.

If you have docker:
```bash
docker run -u postgres -e POSTGRES_HOST_AUTH_METHOD=trust -p 5432:5432 postgres:alpine
```
Once that's running, the README example should work with a modified connection:
```r
con <- RPostgres::dbConnect(RPostgres::Postgres(), host = "localhost", user = "postgres")

library(RPostgres)
dbListTables(con)
dbWriteTable(con, "mtcars", mtcars)
dbListTables(con)

dbListFields(con, "mtcars")
dbReadTable(con, "mtcars")
...
```
I've also tested this on an AWS Redshift instance and am not seeing any apparent issues.
