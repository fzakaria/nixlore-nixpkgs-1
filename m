From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kimai: init at 2.10.0
Date: Sun, 17 Mar 2024 20:11:21 +0000
Message-ID: <296049.rc1527606079@nixpkgs.nixlore.dev>
In-Reply-To: <296049.rc1525732986@nixpkgs.nixlore.dev>
References: <296049@nixpkgs.nixlore.dev> <296049.rc1525732986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296049#discussion_r1527606079
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kimai.nix b/nixos/modules/services/web-apps/kimai.nix
> @@ -0,0 +1,218 @@
> +{ config, pkgs, lib, ... }:
> +
> +with lib;

It makes difficult for anyone to immediately see what's being used from `lib`.

Instead use something like
```nix
let
  inherit (lib) mkOption ...;
in
  ...
```
