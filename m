From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: rework server and include new component
Date: Wed, 30 Apr 2025 13:08:16 +0000
Message-ID: <354032.rc2068630540@nixpkgs.nixlore.dev>
In-Reply-To: <354032.rc2068054897@nixpkgs.nixlore.dev>
References: <354032@nixpkgs.nixlore.dev> <354032.rc2068054897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354032#discussion_r2068630540
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/proxy.nix b/nixos/modules/services/networking/netbird/proxy.nix
> @@ -0,0 +1,110 @@
> [...]
> +    ;
> +  inherit (lib.types) str;
> +  cfg = config.services.netbird.server.proxy;
> +in
> +{
> +  options.services.netbird.server.proxy = {
> +
> +    enableNginx = mkEnableOption "Nginx reverse-proxy for the netbird signal service";

`mkEnableOption` already adds the "Whether to enable" part (see https://github.com/NixOS/nixpkgs/blob/master/lib/options.nix#L187)
