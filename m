From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: add configureNginx option
Date: Mon, 01 Sep 2025 17:08:45 +0000
Message-ID: <385637.rc2314367524@nixpkgs.nixlore.dev>
In-Reply-To: <385637.rc2312624276@nixpkgs.nixlore.dev>
References: <385637@nixpkgs.nixlore.dev> <385637.rc2312624276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385637#discussion_r2314367524
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -380,6 +390,27 @@ in
> [...]
>  
> +        services.nginx = lib.mkIf cfg.configureNginx {
> +          enable = true;
> +          upstreams.paperless.servers."${cfg.address}:${toString cfg.port}" = { };
> +          virtualHosts.${cfg.domain} = {
> +            forceSSL = lib.mkDefault true;
> +            locations = {
> +              "/".proxyPass = "http://paperless";

True, I was thinking of regex matching. Nvm as well :slightly_smiling_face:
