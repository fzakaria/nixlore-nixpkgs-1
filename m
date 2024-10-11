From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnvidia-container: 1.9.0 -> 1.16.2
Date: Fri, 11 Oct 2024 11:44:25 +0000
Message-ID: <347867.rc1796840382@nixpkgs.nixlore.dev>
In-Reply-To: <347867.rc1796707774@nixpkgs.nixlore.dev>
References: <347867@nixpkgs.nixlore.dev> <347867.rc1796707774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347867#discussion_r1796840382
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnvidia-container/package.nix b/pkgs/by-name/li/libnvidia-container/package.nix
> @@ -85,11 +93,25 @@ stdenv.mkDerivation rec {
>    '';
>  
>    env.NIX_CFLAGS_COMPILE = toString [ "-I${libtirpc.dev}/include/tirpc" ];
> -  NIX_LDFLAGS = [ "-L${libtirpc.dev}/lib" "-ltirpc" ];
> +  NIX_LDFLAGS = [
> +    "-L${libtirpc.dev}/lib"

Ok. Looking at the code, it seems that the RPC features don't work without libtirpc at all (so they probably didn't work for quite some time). I just include the right library paths now
