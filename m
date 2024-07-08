From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.openai-triton: prevent from running ldconfig (one more way)
Date: Mon, 08 Jul 2024 22:16:27 +0000
Message-ID: <320888.rc1669392317@nixpkgs.nixlore.dev>
In-Reply-To: <320888.patch.530d5769d57e@nixpkgs.nixlore.dev>
References: <320888@nixpkgs.nixlore.dev> <320888.patch.530d5769d57e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320888#discussion_r1669392317
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -57,6 +57,52 @@ buildPythonPackage rec {
> [...]
> +        --replace "add_subdirectory(FileCheck)" ""
> +
> +      # Don't fetch googletest
> +      substituteInPlace unittest/CMakeLists.txt \
> +        --replace "include (\''${CMAKE_CURRENT_SOURCE_DIR}/googletest.cmake)" ""\
> +        --replace "include(GoogleTest)" "find_package(GTest REQUIRED)"
> +
> +      cat << \EOF > python/triton/common/build.py

This was (very) wrong: https://github.com/NixOS/nixpkgs/issues/325609#issuecomment-2215442911
