From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/archtika: init at 1.0.1
Date: Fri, 03 Jan 2025 04:32:22 +0000
Message-ID: <365218.rc1901458850@nixpkgs.nixlore.dev>
In-Reply-To: <365218.patch.5f7664a53b51@nixpkgs.nixlore.dev>
References: <365218@nixpkgs.nixlore.dev> <365218.patch.5f7664a53b51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365218#discussion_r1901458850
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/archtika.nix b/nixos/modules/services/web-apps/archtika.nix
> @@ -0,0 +1,309 @@
> [...]
> +              proxyPass = "http://localhost:${toString cfg.apiPort}/rpc/export_articles_zip";
> +              extraConfig = ''
> +                default_type application/json;
> +                proxy_set_header Authorization $auth_header;
> +              '';
> +            };
> +            "/api/" = {
> +              proxyPass = "http://localhost:${toString cfg.apiPort}/";

localhost can reference either 127.0.0.1 or ::1 and if not both are functioning you can hit the occasional 500 for no good reason
