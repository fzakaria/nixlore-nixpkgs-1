From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pretalx: init 2023.1.3
Date: Mon, 29 Jan 2024 22:49:11 +0000
Message-ID: <280821.rc1470327871@nixpkgs.nixlore.dev>
In-Reply-To: <280821.patch.8f03632997d9@nixpkgs.nixlore.dev>
References: <280821@nixpkgs.nixlore.dev> <280821.patch.8f03632997d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280821#discussion_r1470327871
X-GitHub-Login: pbsds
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

Where is this dns/host entry set? (Is it dependent in `cfg.settings`?) Please add a comment
