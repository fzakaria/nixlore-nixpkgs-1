From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Wed, 14 Aug 2024 14:42:24 +0000
Message-ID: <287852.rc1717067588@nixpkgs.nixlore.dev>
In-Reply-To: <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1717067588
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/scope.nix b/pkgs/development/compilers/factor-lang/scope.nix
> @@ -1,16 +1,20 @@
> [...]
> -, overrides ? (self: super: {})}:
> +{ lib, pkgs, overrides ? (self: super: { }) }:
>  
>  let
> -  inside = (self:
> -  let callPackage = pkgs.newScope self;
> -  in rec {
> -    interpreter = callPackage ./factor99.nix { inherit (pkgs) stdenv; };

Should we throw an error message about the deprecation of this attribute?

Alternatively, we could also alias it to `factor-lang` (guarded by `config.allowAliases`).
