From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Mon, 03 Mar 2025 21:27:38 +0000
Message-ID: <367695.rc1978264244@nixpkgs.nixlore.dev>
In-Reply-To: <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1978264244
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/hipblaslt/ext-op-first.diff b/pkgs/development/rocm-modules/6/hipblaslt/ext-op-first.diff
> @@ -0,0 +1,22 @@
> [...]
> +index 3d5ace35..8c5a3841 100644
> +--- a/library/src/amd_detail/rocblaslt/src/CMakeLists.txt
> ++++ b/library/src/amd_detail/rocblaslt/src/CMakeLists.txt
> +@@ -58,6 +58,8 @@ if( BUILD_WITH_TENSILE )
> +     set(Tensile_Options ${Tensile_Options} LAZY_LIBRARY_LOADING)
> +   endif()
> + 
> ++  #TensileCreateExtOpLibraries("${PROJECT_BINARY_DIR}/Tensile/library" "${Tensile_ARCHITECTURE}")

This patch adds a commented-out line? That looks a bit unintended :)
