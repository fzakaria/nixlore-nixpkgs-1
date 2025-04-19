From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] myEnvFun: move to by-name
Date: Sat, 19 Apr 2025 00:36:44 +0000
Message-ID: <399900.rc2051288841@nixpkgs.nixlore.dev>
In-Reply-To: <399900.patch.addacfce6873@nixpkgs.nixlore.dev>
References: <399900@nixpkgs.nixlore.dev> <399900.patch.addacfce6873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399900#discussion_r2051288841
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/myEnvFun/package.nix b/pkgs/by-name/my/myEnvFun/package.nix
> @@ -57,10 +57,13 @@
> [...]
>    replaceVars,
>    pkgs,
>  }:
> +let
> +  inherit (stdenv) mkDerivation;
> +in
>  {
>    stdenv ? pkgs.stdenv,

pretty sure the second stdenv can be removed b/c it's not referenced anywhere, but that is api breaking :(.
