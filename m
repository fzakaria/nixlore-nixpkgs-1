From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor; suwayomi-webui: init at 20251230.01
Date: Sun, 05 Apr 2026 16:45:19 +0000
Message-ID: <404187.rc3037081536@nixpkgs.nixlore.dev>
In-Reply-To: <404187.patch.67b58e3a5873@nixpkgs.nixlore.dev>
References: <404187@nixpkgs.nixlore.dev> <404187.patch.67b58e3a5873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404187#discussion_r3037081536
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/suwayomi-server.nix b/nixos/modules/services/web-apps/suwayomi-server.nix
> @@ -15,6 +15,27 @@ let
> [...]
>  
>    format = pkgs.formats.hocon { };
> +
> +  configFile = format.generate "server.conf" (
> +    lib.pipe cfg.settings [
> +      (
> +        settings:
> +        lib.recursiveUpdate settings {

Please use the module system to merge this.
