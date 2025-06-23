From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Proxy-ns package and services.networking.proxy-ns
Date: Mon, 23 Jun 2025 01:54:29 +0000
Message-ID: <416571.rc2160589273@nixpkgs.nixlore.dev>
In-Reply-To: <416571.patch.c59f1d62cd19@nixpkgs.nixlore.dev>
References: <416571@nixpkgs.nixlore.dev> <416571.patch.c59f1d62cd19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416571#discussion_r2160589273
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/proxy-ns.nix b/nixos/modules/services/networking/proxy-ns.nix
> @@ -0,0 +1,74 @@
> [...]
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +let
> +
> +  cfg = config.services.proxy-ns;
> +  config_path = pkgs.writeTextFile {

Use `pkgs.formats.json { }` for this. See https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md
