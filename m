From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscap: init at 1.3.10
Date: Sun, 14 Jul 2024 20:40:39 +0000
Message-ID: <326745.rc1677201843@nixpkgs.nixlore.dev>
In-Reply-To: <326745.rc1677127834@nixpkgs.nixlore.dev>
References: <326745@nixpkgs.nixlore.dev> <326745.rc1677127834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326745#discussion_r1677201843
X-GitHub-Login: Tochiaha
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

solution worked but when testing in local machine i used `${python3.sitePackages}` instead. for the openscap_pm.pm library i made adjustment in prepatch DESTINATION to avoid wrong output. All fine now. I need this #327164 merged before merging openscap. important dependency for buildig yaml path still missing.
