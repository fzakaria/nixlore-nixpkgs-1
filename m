From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnvidia-container: 1.9.0 -> 1.16.2
Date: Fri, 11 Oct 2024 13:46:46 +0000
Message-ID: <347867.rc1796984625@nixpkgs.nixlore.dev>
In-Reply-To: <347867.patch.60b56abc6df0@nixpkgs.nixlore.dev>
References: <347867@nixpkgs.nixlore.dev> <347867.patch.60b56abc6df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347867#discussion_r1796984625
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnvidia-container/package.nix b/pkgs/by-name/li/libnvidia-container/package.nix
> @@ -85,11 +96,25 @@ stdenv.mkDerivation rec {
>    '';
>  
>    env.NIX_CFLAGS_COMPILE = toString [ "-I${libtirpc.dev}/include/tirpc" ];
> -  NIX_LDFLAGS = [ "-L${libtirpc.dev}/lib" "-ltirpc" ];
> +  NIX_LDFLAGS = [
> +    "-L${libtirpc}/lib"

(not a blocker) While at it: there are `get{Lib,Dev,Include}` functions which offer fallback branches and allow changing the target package's output sets
