From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs: add option to specify Nixpkgs source path
Date: Tue, 14 Jan 2025 21:55:30 +0000
Message-ID: <373201.rc1915654983@nixpkgs.nixlore.dev>
In-Reply-To: <373201.patch.43f991bf669b@nixpkgs.nixlore.dev>
References: <373201@nixpkgs.nixlore.dev> <373201.patch.43f991bf669b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373201#discussion_r1915654983
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs-pin.nix b/nixos/modules/misc/nixpkgs-pin.nix
> @@ -6,10 +6,21 @@
>    ...
>  }:
>  let
> -  cfg = config.nixpkgs.flake;
> +  cfg = config.nixpkgs;
> +  usingFlakes = lib ? nixosSystem;

Wouldn't it be better to use new option declaration `nixpkgs.usingFlake` (or similar) that is set from within flake.nix for that?
