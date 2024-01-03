From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-12-20
Date: Wed, 03 Jan 2024 02:23:50 +0000
Message-ID: <275620.rc1440011812@nixpkgs.nixlore.dev>
In-Reply-To: <275620.patch.66f39fe75d66@nixpkgs.nixlore.dev>
References: <275620@nixpkgs.nixlore.dev> <275620.patch.66f39fe75d66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275620#discussion_r1440011812
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitbake-language-server/package.nix b/pkgs/by-name/bi/bitbake-language-server/package.nix
> @@ -26,13 +26,7 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> -  # The scikit-build-core runs CMake internally so we must let it run the configure step itself.
> -  dontUseCmakeConfigure = true;
> -  SKBUILD_CMAKE_ARGS = lib.strings.concatStringsSep ";" [
> -    "-DFETCHCONTENT_FULLY_DISCONNECTED=ON"
> -    "-DFETCHCONTENT_QUIET=OFF"
> -    "-DFETCHCONTENT_SOURCE_DIR_TREE-SITTER-BITBAKE=${tree-sitter-bitbake}"
> -  ];
> +  SETUPTOOLS_SCM_PRETEND_VERSION = version;

This is redundant, since setuptools-scm now has a setupHook setting it.
