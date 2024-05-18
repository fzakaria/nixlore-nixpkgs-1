From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/smokeping: use nginx instead of thttpd
Date: Sat, 18 May 2024 19:58:09 +0000
Message-ID: <311039.rc1605889570@nixpkgs.nixlore.dev>
In-Reply-To: <311039.rc1605720132@nixpkgs.nixlore.dev>
References: <311039@nixpkgs.nixlore.dev> <311039.rc1605720132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311039#discussion_r1605889570
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -399,6 +399,10 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - `halloy` package was updated past 2024.5 which introduced a breaking change by switching the config format from YAML to TOML. See https://github.com/squidowl/halloy/releases/tag/2024.5 for details.
>  
> +- If `services.smokeping.webService` was enabled, smokeping is now served via nginx instead of thttpd. This change brings the following consequences:
> +  - The default port for smokeping is now the nginx default port 80 instead of 8081.
> +  - The option `services.smokeping.port` has been removed. To customize the port, use `services.nginx.virtualHosts.smokeping.listen.*.port`.
> +

To be more specific, nginx offers an option to enable ssl for all your vhosts at once, which would break by having this separate port option.
