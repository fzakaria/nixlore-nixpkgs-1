From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/roundcube: update nginx configuration
Date: Fri, 29 Dec 2023 18:23:37 +0000
Message-ID: <276496.rc1438364470@nixpkgs.nixlore.dev>
In-Reply-To: <276496.patch.7ead602f9376@nixpkgs.nixlore.dev>
References: <276496@nixpkgs.nixlore.dev> <276496.patch.7ead602f9376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276496#discussion_r1438364470
X-GitHub-Login: Ma27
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

I have mixed feelings here, what's the rationale for removing that?

These are options that can trivially be disabled (in contrast to header configurations in extraConfig) and this will probably a notable inconvenience for ~everyone else using that.
