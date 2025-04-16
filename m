From: "vinylen" <vinylen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usque: init at 1.4.1
Date: Wed, 16 Apr 2025 06:47:32 +0000
Message-ID: <399064.rc2046201720@nixpkgs.nixlore.dev>
In-Reply-To: <399064.rc2046105081@nixpkgs.nixlore.dev>
References: <399064@nixpkgs.nixlore.dev> <399064.rc2046105081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399064#discussion_r2046201720
X-GitHub-Login: vinylen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usque/package.nix b/pkgs/by-name/us/usque/package.nix
> @@ -0,0 +1,31 @@
> +{
> +  fetchFromGitHub,
> +  buildGoModule,
> +  lib,
> +}:
> +buildGoModule rec {

You can read some about it here: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/doc/stdenv/stdenv.chapter.md#fixed-point-arguments-of-mkderivation-mkderivation-recursive-attributes

> The rec keyword works at the syntax level and is unaware of overriding. 

Although it would not really make a difference in this case, i personally would set it to finalAttrs instead of rec just to be more flexible for future changes to the package :)
