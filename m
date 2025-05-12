From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.opensfm: fix build, fixup, add maintainer pbsds
Date: Mon, 12 May 2025 14:56:20 +0000
Message-ID: <406414.rc2084875915@nixpkgs.nixlore.dev>
In-Reply-To: <406414.patch.95a230e3bb7f@nixpkgs.nixlore.dev>
References: <406414@nixpkgs.nixlore.dev> <406414.patch.95a230e3bb7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406414#discussion_r2084875915
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
> @@ -64,16 +66,25 @@ buildPythonPackage rec {
>      echo 'feature_type: SIFT' >> data/berlin/config.yaml
>      echo 'feature_type: HAHOG' >> data/lund/config.yaml
>  
> +    # make opensfm correctly import glog headers
> +    substituteInPlace opensfm/src/CMakeLists.txt \
> +      --replace \
> +        'find_package(glog REQUIRED)' \
> +        "add_compile_definitions(GLOG_USE_GLOG_EXPORT)"$'\n'"find_package(glog REQUIRED)"

Can't we do https://cmake.org/cmake/help/latest/variable/CMAKE_LANG_FLAGS.html#variable:CMAKE_%3CLANG%3E_FLAGS instead? Would be less fragile wrt overrides/updates probably
