From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.opensfm: fix build, fixup, add maintainer pbsds
Date: Wed, 14 May 2025 18:59:05 +0000
Message-ID: <406414.rc2089554484@nixpkgs.nixlore.dev>
In-Reply-To: <406414.rc2084875915@nixpkgs.nixlore.dev>
References: <406414@nixpkgs.nixlore.dev> <406414.rc2084875915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406414#discussion_r2089554484
X-GitHub-Login: pbsds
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

I'm not a cmake wizard so i couldn't make it work, but CXXFLAGS did work
