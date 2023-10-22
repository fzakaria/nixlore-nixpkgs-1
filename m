From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haproxy: 2.9.2 -> 2.9.3; Enable QUIC support
Date: Sun, 22 Oct 2023 16:45:15 +0000
Message-ID: <262401.rc1367935261@nixpkgs.nixlore.dev>
In-Reply-To: <262401.patch.6d3fd3e368a6@nixpkgs.nixlore.dev>
References: <262401@nixpkgs.nixlore.dev> <262401.patch.6d3fd3e368a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262401#discussion_r1367935261
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/haproxy/default.nix b/pkgs/tools/networking/haproxy/default.nix
> @@ -1,22 +1,39 @@
> [...]
>  
> -stdenv.mkDerivation (finalAttrs: {
> +let
> +  sslPkgs = {
> +    inherit libressl quictls boringssl openssl;
> +    wolfssl = wolfssl-haproxy;
> +  };
> +  sslPkg = sslPkgs.${sslLibrary};

We should probably just override the packages and override openssl like we do for nginx than this other layer of abstraction.
