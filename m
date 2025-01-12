From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zipline: init module
Date: Sun, 12 Jan 2025 16:21:45 +0000
Message-ID: <370878.rc1912486196@nixpkgs.nixlore.dev>
In-Reply-To: <370878.patch.24f222fbe036@nixpkgs.nixlore.dev>
References: <370878@nixpkgs.nixlore.dev> <370878.patch.24f222fbe036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370878#discussion_r1912486196
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/zipline.nix b/nixos/modules/services/web-apps/zipline.nix
> @@ -0,0 +1,112 @@
> [...]
> +
> +  options.services.zipline = {
> +    enable = lib.mkEnableOption "Zipline";
> +
> +    package = lib.mkPackageOption pkgs "zipline" { };
> +
> +    settings = lib.mkOption {
> +      type = lib.types.attrsOf lib.types.str;

We should use a submodule type otherwise the module system is not properly merging multiple of those.
