From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Mon, 02 Jun 2025 15:37:34 +0000
Message-ID: <413255.rc2121529783@nixpkgs.nixlore.dev>
In-Reply-To: <413255.patch.c81e4553eb28@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev> <413255.patch.c81e4553eb28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#discussion_r2121529783
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -85,6 +189,11 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeBool "ENABLE_ASSERTIONS" false)
>      (lib.cmakeFeature "OVERRIDE_VERSION" finalAttrs.version)
>      (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
> +    (lib.cmakeBool "BUILD_THUNKS" true)
> +    (lib.cmakeFeature "X86_32_TOOLCHAIN_FILE" "${toolchain32}")
> +    (lib.cmakeFeature "X86_64_TOOLCHAIN_FILE" "${toolchain}")
> +    (lib.cmakeFeature "X86_DEV_ROOTFS" "${devRootFS}")
> +    (lib.cmakeFeature "OVERRIDE_VERSION" "2506")

`OVERRIDE_VERSION` is present twice here
