From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastapi-dls: init
Date: Thu, 27 Mar 2025 13:16:57 +0000
Message-ID: <358647.rc2016561967@nixpkgs.nixlore.dev>
In-Reply-To: <358647.rc2015139486@nixpkgs.nixlore.dev>
References: <358647@nixpkgs.nixlore.dev> <358647.rc2015139486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358647#discussion_r2016561967
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/fastapi-dls.nix b/nixos/modules/services/misc/fastapi-dls.nix
> @@ -0,0 +1,102 @@
> [...]
> +  config,
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +let
> +  cfg = config.services.fastapi-dls;
> +  stateDir = "/var/lib/fastapi-dls";

We are running in a systemd service with DynamicUser. /var/lib (where the state dir will be linked under /var/lib/private in the un-sandboxed file system view) is the only persistent location available to us, and files will get a service unique UID, so you can't share the same path with other services. The only thing a user could change is the directory name, which I cannot come up any valid reason to do it.

If for some reason the user wants to run multiple services, or reloacte the state dir, they can use NixOS container.
