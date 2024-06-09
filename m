From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php81: restore patch for libxml2 on darwin
Date: Sun, 09 Jun 2024 14:48:48 +0000
Message-ID: <318536.rc1632316522@nixpkgs.nixlore.dev>
In-Reply-To: <318536.patch.b09b1844d3f8@nixpkgs.nixlore.dev>
References: <318536@nixpkgs.nixlore.dev> <318536.patch.b09b1844d3f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318536#discussion_r1632316522
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/8.1.nix b/pkgs/development/interpreters/php/8.1.nix
> @@ -1,9 +1,17 @@
> -{ callPackage, ... }@_args:
> +{ callPackage, fetchpatch, ... }@_args:
>  
>  let
> -  base = callPackage ./generic.nix (_args // {
> +  base = callPackage ./generic.nix ((removeAttrs _args [ fetchpatch ]) // {

The list should contain strings.
