From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/roundcube: update nginx configuration
Date: Fri, 29 Dec 2023 18:57:24 +0000
Message-ID: <276496.rc1438374293@nixpkgs.nixlore.dev>
In-Reply-To: <276496.rc1438364470@nixpkgs.nixlore.dev>
References: <276496@nixpkgs.nixlore.dev> <276496.rc1438364470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276496#discussion_r1438374293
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

While I understand this reasoning (and I don't want to open up another bottle of worms like this by adding e.g. arbitrary headers to just a bunch of modules) this will really cause an unnecessary inconvenience for everybody upgrading to the next stable nixos. Especially fun for folks who are on nixos-unstable as this can only be spotted by reading the release notes.

If we want to fix the underlying issue, this should happen in a more coordinated effort.
