From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/smokeping: use nginx instead of thttpd
Date: Sat, 18 May 2024 09:23:03 +0000
Message-ID: <311039.rc1605732041@nixpkgs.nixlore.dev>
In-Reply-To: <311039.rc1605720132@nixpkgs.nixlore.dev>
References: <311039@nixpkgs.nixlore.dev> <311039.rc1605720132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311039#discussion_r1605732041
X-GitHub-Login: flokli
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

That essentially made it impossible to use the SSL functionalities the nginx vhosts did provide, or at least very unpredictable. We would need to carry a lot of complicated fallback logic, just for the sake of still providing the old port option. The maintenance overhead stood in no relation to the usefulness of that port option.

Moving this to plain nginx vhosts makes things much more predictable, using a well-maintained stack. We don't need another webserver, it's now just nginx vhost config, and if you want to use something else, you still can, configuring something similar to the nginx config in your webserver.
