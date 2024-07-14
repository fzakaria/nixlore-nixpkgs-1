From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscap: init at 1.3.10
Date: Sun, 14 Jul 2024 19:00:44 +0000
Message-ID: <326745.rc1677188467@nixpkgs.nixlore.dev>
In-Reply-To: <326745.rc1677127834@nixpkgs.nixlore.dev>
References: <326745@nixpkgs.nixlore.dev> <326745.rc1677127834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326745#discussion_r1677188467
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

ok. But AFAIK CMAKE should install python dependencies in `$out/lib/python3.12/site-packages` so, this should be
`"${python3.pkgs.python.sitePackages}"` which will evaluate to `lib/python3.12/site-packages`
