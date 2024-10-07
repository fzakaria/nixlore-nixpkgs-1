From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Searxng rework, searxng: 0-unstable-2025-07-08 -> 0-unstable-2025-07-11
Date: Mon, 07 Oct 2024 14:35:21 +0000
Message-ID: <346777.rc1790350897@nixpkgs.nixlore.dev>
In-Reply-To: <346777.patch.11ba4eb03ea6@nixpkgs.nixlore.dev>
References: <346777@nixpkgs.nixlore.dev> <346777.patch.11ba4eb03ea6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346777#discussion_r1790350897
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
> @@ -176,97 +191,132 @@ in
> [...]
> +        virtualHosts."${cfg.domain}".locations = {
> +          "/" = {
> +            uwsgiPass = "searx";
> +            extraConfig = ''
> +              include ${config.services.nginx.package}/conf/uwsgi_params;
> +            '';
> +          };
> +          "/static/".alias = lib.mkDefault "${config.services.searx.package}/share/static/";

```suggestion
          "/static/".alias = lib.mkDefault "${cfg.package}/share/static/";
```
