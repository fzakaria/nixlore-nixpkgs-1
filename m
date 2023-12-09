From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: Test optionless module errors from #131205
Date: Sat, 09 Dec 2023 19:38:55 +0000
Message-ID: <272709.rc1421561903@nixpkgs.nixlore.dev>
In-Reply-To: <272709.rc1421412533@nixpkgs.nixlore.dev>
References: <272709@nixpkgs.nixlore.dev> <272709.rc1421412533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272709#discussion_r1421561903
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/error-mkOption-in-config.nix b/lib/tests/modules/error-mkOption-in-config.nix
> @@ -0,0 +1,10 @@
> +{ lib, ... }:
> +let
> +  inherit (lib) mkOption;
> +in
> +{
> +  wrong1 = mkOption {
> +  };
> +  nest.wrong2 = mkOption {

Done, and added comments to say that it currently throws for `config` anyway.
