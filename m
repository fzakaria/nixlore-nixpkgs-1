From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] semaphoreui: init at v2.19.17
Date: Sun, 06 Jul 2025 19:57:02 +0000
Message-ID: <422896.rc2188547499@nixpkgs.nixlore.dev>
In-Reply-To: <422896.patch.cc6a9f852444@nixpkgs.nixlore.dev>
References: <422896@nixpkgs.nixlore.dev> <422896.patch.cc6a9f852444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422896#discussion_r2188547499
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/semaphoreui.nix b/nixos/modules/services/web-apps/semaphoreui.nix
> @@ -0,0 +1,413 @@
> [...]
> +
> +with lib;
> +
> +let
> +  cfg = config.services.semaphoreui;
> +
> +  # Create the configuration file
> +  configFile = pkgs.writeText "config.json" (

We have `pkgs.formats.json` for that, use it instead (look up examples in other Nixpkgs entries)
