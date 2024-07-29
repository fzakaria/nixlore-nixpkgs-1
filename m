From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.triton*: 2.1.0 -> 3.0.0
Date: Mon, 29 Jul 2024 14:21:35 +0000
Message-ID: <328247.rc1695329127@nixpkgs.nixlore.dev>
In-Reply-To: <328247.patch.2aa951facd53@nixpkgs.nixlore.dev>
References: <328247@nixpkgs.nixlore.dev> <328247.patch.2aa951facd53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328247#discussion_r1695329127
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
> @@ -1,106 +1,56 @@
> [...]
> +      # remove any downloads
>        substituteInPlace python/setup.py \
> -        --replace "= get_thirdparty_packages(triton_cache_path)" "= os.environ[\"cmakeFlags\"].split()"
> -
> -      # Already defined in llvm, when built with -DLLVM_INSTALL_UTILS
> -      substituteInPlace bin/CMakeLists.txt \
> -        --replace "add_subdirectory(FileCheck)" ""
> +        --replace-fail "get_json_package_info(), get_pybind11_package_info()" ""\

You've removed the `cmakeFlags` integration (probably didn't mean to?) and kept the comment
