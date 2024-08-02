From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {stdenv,ninja}: add support for `NIX_LOAD_LIMIT`
Date: Fri, 02 Aug 2024 22:15:52 +0000
Message-ID: <328677.rc1702366127@nixpkgs.nixlore.dev>
In-Reply-To: <328677.patch.f76f312b9c4f@nixpkgs.nixlore.dev>
References: <328677@nixpkgs.nixlore.dev> <328677.patch.f76f312b9c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328677#discussion_r1702366127
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1391,6 +1403,7 @@ buildPhase() {
>          local flagsArray=(
>              ${enableParallelBuilding:+-j${NIX_BUILD_CORES}}
>              SHELL="$SHELL"
> +            ${NIX_LOAD_LIMIT:+-l${NIX_LOAD_LIMIT}}

From `make --help`:

```
  -l [N], --load-average[=N], --max-load[=N]
                              Don't start multiple jobs unless load is below N.
```
