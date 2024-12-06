From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Fri, 06 Dec 2024 22:35:15 +0000
Message-ID: <350069.rc1874071545@nixpkgs.nixlore.dev>
In-Reply-To: <350069.patch.87ae7fe2470d@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev> <350069.patch.87ae7fe2470d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#discussion_r1874071545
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

Should we include `"-DCUDA_TOOLKIT_ROOT_DIR=${prev.cudaPackages.cudatoolkit}"` since that's what me and @Mistyttm found to make NVENC work with WiVRn (and also makes it not end the build because of CMake requiring it for cuda support)?
