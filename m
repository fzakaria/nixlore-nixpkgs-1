From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: fix cuda support
Date: Sun, 31 Dec 2023 15:56:51 +0000
Message-ID: <277709.rc1438902684@nixpkgs.nixlore.dev>
In-Reply-To: <277709.rc1438870850@nixpkgs.nixlore.dev>
References: <277709@nixpkgs.nixlore.dev> <277709.rc1438870850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277709#discussion_r1438902684
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -140,7 +144,7 @@ stdenv.mkDerivation (finalAttrs: {
>      license = licenses.mit;
>      mainProgram = "llama-cpp-main";
>      maintainers = with maintainers; [ dit7ya elohmeier ];
> -    broken = stdenv.isDarwin && stdenv.isx86_64;
> +    broken = (effectiveStdenv.isDarwin && effectiveStdenv.isx86_64) || lib.count lib.id [openclSupport openblasSupport rocmSupport cudaSupport] == 0;

trying to compile on x86_64 darwin I get the following failure

/tmp/nix-build-llama-cpp-1710.drv-0/source/ggml-metal.m:8:9: fatal error: 'M…
┃        > #import <Metal/Metal.h>
