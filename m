From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscap: init at 1.3.10
Date: Sun, 14 Jul 2024 18:36:56 +0000
Message-ID: <326745.rc1677184498@nixpkgs.nixlore.dev>
In-Reply-To: <326745.rc1677127834@nixpkgs.nixlore.dev>
References: <326745@nixpkgs.nixlore.dev> <326745.rc1677127834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326745#discussion_r1677184498
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscap/package.nix b/pkgs/by-name/op/openscap/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +    "-DENABLE_DOCS=TRUE"
> +    "-DENABLE_TESTS=TRUE"
> +    "-DENABLE_OSCAP_UTIL=TRUE"
> +    "-DENABLE_OSCAP_UTIL_CHROOT=TRUE"
> +    "-DENABLE_OSCAP_UTIL_SSH=TRUE"
> +    "-DENABLE_OSCAP_UTIL_DOCKER=TRUE"
> +    "-DENABLE_VALGRIND=TRUE"
> +    "-DPYTHON_SITE_PACKAGES_INSTALL_DIR=lib/${python3Packages.python.interpreter}"

But `lib/${python3Packages.python.interpreter}"`
evaluates to `lib//nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/bin/python3.12` (not lib).
So you would need 
`${python3}/${python3.pkgs.python.sitePackages}` which evaluates to
`/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/python3.12/site-packages` right?
