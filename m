From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tools: start cleanup
Date: Thu, 19 Sep 2024 17:32:31 +0000
Message-ID: <343075.rc1767329521@nixpkgs.nixlore.dev>
In-Reply-To: <343075.rc1767327884@nixpkgs.nixlore.dev>
References: <343075@nixpkgs.nixlore.dev> <343075.rc1767327884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343075#discussion_r1767329521
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-build-vms/build-vms.nix b/pkgs/by-name/ni/nixos-build-vms/build-vms.nix
> @@ -9,9 +9,9 @@ let
>      imports = [ module ];
>    }) (import networkExpr);
>  
> -  pkgs = import ../../../../.. { inherit system config; };
> +  pkgs = import ../../../.. { inherit system config; };
>  
> -  testing = import ../../../../lib/testing-python.nix {
> +  testing = import ../../../../nixos/lib/testing-python.nix {

Honestly it should be a channel reference because nixos-build-vms already refers to _this very file_ through one.
