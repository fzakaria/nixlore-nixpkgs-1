From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Fri, 06 Dec 2024 22:45:15 +0000
Message-ID: <350069.rc1874086966@nixpkgs.nixlore.dev>
In-Reply-To: <350069.rc1874071545@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev> <350069.rc1874071545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#discussion_r1874086966
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
> @@ -85,62 +117,121 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    (lib.cmakeBool "WIVRN_FEATURE_STEAMVR_LIGHTHOUSE" true)
>      (lib.cmakeBool "WIVRN_BUILD_CLIENT" false)
> +    (lib.cmakeBool "WIVRN_BUILD_DASHBOARD" true)
> +    (lib.cmakeBool "WIVRN_CHECK_CAPSYSNICE" false)
>      (lib.cmakeBool "WIVRN_OPENXR_INSTALL_ABSOLUTE_RUNTIME_PATH" true)
>      (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
> +    (lib.cmakeFeature "GIT_DESC" "${finalAttrs.version}")
>      (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_MONADO" "${finalAttrs.monado}")

I used the overlay that Mistyttm's overlay too and it still requires that flag to be set (CMake itself ends the build saying `CMake Error  Specify CUDA_TOOLKIT_ROOT_DIR`".. I've had other packages do similarly explicitly because I enabled the `cudaSupport` flag via `nixpkgs.config.cudaSupport = true`
