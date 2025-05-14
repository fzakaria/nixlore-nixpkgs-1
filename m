From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: patch `libxl` to search for `qemu-system-i386` properly
Date: Wed, 14 May 2025 17:35:12 +0000
Message-ID: <365890.rc2089425314@nixpkgs.nixlore.dev>
In-Reply-To: <365890.rc2087986868@nixpkgs.nixlore.dev>
References: <365890@nixpkgs.nixlore.dev> <365890.rc2087986868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365890#discussion_r2089425314
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/xen/default.nix b/pkgs/build-support/xen/default.nix
> @@ -114,10 +115,14 @@ let
> [...]
> +  genericPatches = [ "0001-tools-libxl-search-PATH-for-QEMU-if-QEMU_XEN_PATH-is.patch" ];
>  in
>  
>  stdenv.mkDerivation (finalAttrs: {
> -  inherit pname version patches;
> +  inherit pname version;
> +
> +  patches = optionals withGenericPatches genericPatches ++ patches;

Updated
