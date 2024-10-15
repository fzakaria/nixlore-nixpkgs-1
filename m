From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swapspace: init module
Date: Tue, 15 Oct 2024 03:21:09 +0000
Message-ID: <348588.rc1800385128@nixpkgs.nixlore.dev>
In-Reply-To: <348588.rc1800214097@nixpkgs.nixlore.dev>
References: <348588@nixpkgs.nixlore.dev> <348588.rc1800214097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348588#discussion_r1800385128
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/swapspace.nix b/nixos/modules/services/system/swapspace.nix
> @@ -0,0 +1,106 @@
> [...]
> +  inherit (lib)
> +    types
> +    mkOption
> +    mkPackageOption
> +    mkEnableOption
> +    ;
> +  configFile = pkgs.writeText "swapspace.conf" (
> +    lib.concatStringsSep "\n" (lib.mapAttrsToList (n: v: "${n}=${toString v}") cfg.settings)

I've tried to add each option description as a comment in the conf file. But it was [ugly](https://github.com/phanirithvij/system/commit/15f78b9c454957cd430b5199d69a86bdb47221f8#diff-726f6e4b8f610b6251f20ec7bb8cb15fabec4a34917c8a26a5582540c4249cfcR61), I will see if it can be done with `lib.generators.toKeyValue` if not I will let it be.
