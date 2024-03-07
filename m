From: "funkeleinhorn" <funkeleinhorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor flashprog
Date: Thu, 07 Mar 2024 12:23:02 +0000
Message-ID: <291897.rc1516066968@nixpkgs.nixlore.dev>
In-Reply-To: <291897.patch.306fe56f63d8@nixpkgs.nixlore.dev>
References: <291897@nixpkgs.nixlore.dev> <291897.patch.306fe56f63d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291897#discussion_r1516066968
X-GitHub-Login: funkeleinhorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
> @@ -2,15 +2,17 @@
> [...]
>  , pkg-config
>  , stdenv
> +, withJlink ? true
> +, withGpio ? stdenv.isLinux
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation {

Removed the `rec` as it is not used right now and my LSP/IDE showed a warning because of it.
