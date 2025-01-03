From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.triton: fix torch.compile
Date: Fri, 03 Jan 2025 21:58:41 +0000
Message-ID: <369495.rc1902198155@nixpkgs.nixlore.dev>
In-Reply-To: <369495.patch.2586c3adf756@nixpkgs.nixlore.dev>
References: <369495@nixpkgs.nixlore.dev> <369495.patch.2586c3adf756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369495#discussion_r1902198155
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
> @@ -69,20 +69,32 @@ buildPythonPackage {
> [...]
> -      --replace-fail "include (\''${CMAKE_CURRENT_SOURCE_DIR}/googletest.cmake)" ""\
> -      --replace-fail "include(GoogleTest)" "find_package(GTest REQUIRED)"
> -  '';
> +    + ''
> +      substituteInPlace unittest/CMakeLists.txt \
> +        --replace-fail "include (\''${CMAKE_CURRENT_SOURCE_DIR}/googletest.cmake)" ""\
> +        --replace-fail "include(GoogleTest)" "find_package(GTest REQUIRED)"
> +    ''

Side note: I don't think this is worth inflating the diff, because the only likely reason we might touch this code in future is by removing the whole block when it's no longer necessary. I hope...
