From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pretalx: init 2023.1.3
Date: Tue, 30 Jan 2024 16:25:41 +0000
Message-ID: <280821.rc1471551212@nixpkgs.nixlore.dev>
In-Reply-To: <280821.rc1470327871@nixpkgs.nixlore.dev>
References: <280821@nixpkgs.nixlore.dev> <280821.rc1470327871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280821#discussion_r1471551212
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pretalx.nix b/nixos/modules/services/web-apps/pretalx.nix
> @@ -0,0 +1,414 @@
> [...]
> +        virtualHosts.${cfg.nginx.domain} = {
> +          # https://docs.pretalx.org/administrator/installation.html#step-7-ssl
> +          extraConfig = ''
> +            more_set_headers Referrer-Policy same-origin;
> +            more_set_headers X-Content-Type-Options nosniff;
> +          '';
> +          locations = {
> +            "/".proxyPass = "http://pretalx";

That's standard nginx syntax on how to refer to upstreams. I don't think we need a comment here.
