From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/roundcube: update nginx configuration
Date: Fri, 29 Dec 2023 19:41:07 +0000
Message-ID: <276496.rc1438390533@nixpkgs.nixlore.dev>
In-Reply-To: <276496.rc1438364470@nixpkgs.nixlore.dev>
References: <276496@nixpkgs.nixlore.dev> <276496.rc1438364470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276496#discussion_r1438390533
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
> @@ -142,26 +148,23 @@ in
> [...]
>  
> -    services.nginx = {
> +    services.nginx = lib.mkIf cfg.configureNginx {
>        enable = true;
>        virtualHosts = {
>          ${cfg.hostName} = {
> -          forceSSL = mkDefault true;
> -          enableACME = mkDefault true;

Removed this changes.
