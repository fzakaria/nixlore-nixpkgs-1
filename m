From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbeaver-bin: fix build on aarch64-linux
Date: Fri, 14 Feb 2025 09:28:30 +0000
Message-ID: <381766.rc1955825199@nixpkgs.nixlore.dev>
In-Reply-To: <381766.rc1955813020@nixpkgs.nixlore.dev>
References: <381766@nixpkgs.nixlore.dev> <381766.rc1955813020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381766#discussion_r1955825199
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

Thanks a lot for testing, I see in the `installPhase` where these 2 different locations are coming from. To write less platform dependent code, I moved it to `preInstall`, can you check it again?
