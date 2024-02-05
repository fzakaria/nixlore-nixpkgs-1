From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/no-x-libs: add fastfetch
Date: Mon, 05 Feb 2024 13:39:33 +0000
Message-ID: <286341.rc1478268620@nixpkgs.nixlore.dev>
In-Reply-To: <286341.patch.83045befd368@nixpkgs.nixlore.dev>
References: <286341@nixpkgs.nixlore.dev> <286341.patch.83045befd368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286341#discussion_r1478268620
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fastfetch/default.nix b/pkgs/tools/misc/fastfetch/default.nix
> @@ -88,8 +111,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    cmakeFlags = [
> -    "-DCMAKE_INSTALL_SYSCONFDIR=${placeholder "out"}/etc"
> -    "-DENABLE_SYSTEM_YYJSON=YES"
> +    (lib.cmakeOptionType "filepath" "CMAKE_INSTALL_SYSCONFDIR" "${placeholder "out"}/etc")
> +    (lib.cmakeBool "ENABLE_DIRECTX_HEADERS" false)
> +    (lib.cmakeBool "ENABLE_DRM" false)
> +    (lib.cmakeBool "ENABLE_IMAGEMAGICK6" false)

Is this somewhat selectable?
