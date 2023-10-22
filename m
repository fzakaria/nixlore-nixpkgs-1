From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rocprofiler: fix rocprof and rocprofv2
Date: Sun, 22 Oct 2023 19:57:09 +0000
Message-ID: <262798.rc1367961360@nixpkgs.nixlore.dev>
In-Reply-To: <262798.rc1367961136@nixpkgs.nixlore.dev>
References: <262798@nixpkgs.nixlore.dev> <262798.rc1367961136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262798#discussion_r1367961360
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/5/rocprofiler/default.nix b/pkgs/development/rocm-modules/5/rocprofiler/default.nix
> @@ -79,16 +93,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    '';
>  
> -  postBuild = ''
> -    # HSACO aren't being built for some reason
> -    substituteInPlace test/cmake_install.cmake \
> -      --replace "file(INSTALL DESTINATION \"\''${CMAKE_INSTALL_PREFIX}/share/rocprofiler/tests-v1\" TYPE FILE FILES \"" "message(\""
> +  postInstall = ''
> +    # ???

Confusion, on why the two libraries below didn't already have the executable bit.
