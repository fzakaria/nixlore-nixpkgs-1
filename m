From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Sun, 11 Feb 2024 04:30:31 +0000
Message-ID: <274052.rc1485460989@nixpkgs.nixlore.dev>
In-Reply-To: <274052.r1874301094@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.r1874301094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1485460989
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,278 @@
> +{ config, lib, pkgs, utils, ... }:
> +
> +with lib;

```suggestion
```
please don't use `with` like this.
to address #208242 for this module, uses of `with` such as this should be avoided.
consider `inherits` where you find yourself using `lib.foo` excessively.
