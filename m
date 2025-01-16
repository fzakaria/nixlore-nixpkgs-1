From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ld64: 951.9 -> 954.16
Date: Thu, 16 Jan 2025 20:42:52 +0000
Message-ID: <369988.rc1919172334@nixpkgs.nixlore.dev>
In-Reply-To: <369988.patch.d91bce4ad55e@nixpkgs.nixlore.dev>
References: <369988@nixpkgs.nixlore.dev> <369988.patch.d91bce4ad55e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369988#discussion_r1919172334
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/package.nix b/pkgs/by-name/ld/ld64/package.nix
> @@ -182,17 +154,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      export NIX_CFLAGS_LINK+=" -L$SDKROOT/usr/lib"
> -    meson setup build-install-check -Db_lto=true --buildtype=$mesonBuildType${
> -      lib.optionalString (targetPrefix != "") " -Dtarget_prefix=${targetPrefix}"
> +    meson setup build-install-check --buildtype=$mesonBuildType ${
> +      lib.escapeShellArgs [
> +        (lib.mesonBool "b_lto" true)
> +        (lib.mesonOption "libllvm_path" "${lib.getLib llvm}")
> +      ]

Same nit, but also is there anything we can do to avoid the duplication here?
