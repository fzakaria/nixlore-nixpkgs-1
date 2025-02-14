From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbeaver-bin: fix build on aarch64-linux
Date: Fri, 14 Feb 2025 10:13:29 +0000
Message-ID: <381766.rc1955894997@nixpkgs.nixlore.dev>
In-Reply-To: <381766.rc1955813020@nixpkgs.nixlore.dev>
References: <381766@nixpkgs.nixlore.dev> <381766.rc1955813020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381766#discussion_r1955894997
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbeaver-bin/package.nix b/pkgs/by-name/db/dbeaver-bin/package.nix
> @@ -107,9 +110,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>  
> -  autoPatchelfIgnoreMissingDeps = [
> -    "libc.so.8"
> -  ];
> +  preFixup = ''
> +    # most directories are for different architectures, only keep what we need
> +    shopt -s extglob
> +    pushd $out/opt/dbeaver/plugins/com.sun.jna_5.15.0.v20240915-2000/com/sun/jna/

There was also `Contents` that I missed, thanks and this should fix it
