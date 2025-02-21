From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] openvscode-server: 1.88.1 -> 1.99.3
Date: Fri, 21 Feb 2025 14:56:17 +0000
Message-ID: <383648.rc1965624286@nixpkgs.nixlore.dev>
In-Reply-To: <383648.rc1965529371@nixpkgs.nixlore.dev>
References: <383648@nixpkgs.nixlore.dev> <383648.rc1965529371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383648#discussion_r1965624286
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openvscode-server/default.nix b/pkgs/servers/openvscode-server/default.nix
> @@ -44,74 +39,69 @@ let
> [...]
> -    ln -s -f ${esbuild'}/bin/esbuild ${path}/node_modules/esbuild/bin/esbuild
> -  '';
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "openvscode-server";
> -  version = "1.88.1";
> +
> +  inherit nodejs version;

Left over from trying to use buildNpmPackage. Cleaned up now.
