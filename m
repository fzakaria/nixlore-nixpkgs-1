From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/slskd: refactor and add config file options
Date: Sun, 24 Mar 2024 20:26:41 +0000
Message-ID: <281075.rc1536904972@nixpkgs.nixlore.dev>
In-Reply-To: <281075.patch.4da76cc6f486@nixpkgs.nixlore.dev>
References: <281075@nixpkgs.nixlore.dev> <281075.patch.4da76cc6f486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281075#discussion_r1536904972
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/slskd.nix b/nixos/modules/services/web-apps/slskd.nix
> @@ -194,18 +313,21 @@ in {
> [...]
> -      startAt = "daily";
> +    services.nginx = lib.mkIf (cfg.domain != null) {
> +      enable = lib.mkDefault true;
> +      virtualHosts."${cfg.domain}" = lib.mkMerge [
> +        cfg.nginx
> +        {
> +          locations."${cfg.settings.web.url_base}" = {
> +            proxyPass = "http://localhost:${toString cfg.settings.web.port}";

Unless the program is listening on both ipv4 and ipv6, using localhost with generate the occasional 500.
