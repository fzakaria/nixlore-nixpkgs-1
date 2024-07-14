From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscap: init at 1.3.10
Date: Sun, 14 Jul 2024 15:51:26 +0000
Message-ID: <326745.rc1677160169@nixpkgs.nixlore.dev>
In-Reply-To: <326745.rc1677127834@nixpkgs.nixlore.dev>
References: <326745@nixpkgs.nixlore.dev> <326745.rc1677127834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326745#discussion_r1677160169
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

you are correct but cmake does't recognise it as an output path unless some output is specified like `lib` otherwise build process fails. to complete the build process an output is needed but it still produces result like $out/lib/ni/store/8o.../python3.12/lib/openscap_pm.pm. any solution to prevent such output?
