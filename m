From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rabbitmq: prefer 'install' over 'mkdir/chmod/chown'
Date: Sat, 27 Jan 2024 08:54:27 +0000
Message-ID: <284117.rc1468421297@nixpkgs.nixlore.dev>
In-Reply-To: <284117.patch.676139408304@nixpkgs.nixlore.dev>
References: <284117@nixpkgs.nixlore.dev> <284117.patch.676139408304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284117#discussion_r1468421297
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/amqp/rabbitmq.nix b/nixos/modules/services/amqp/rabbitmq.nix
> @@ -210,8 +210,7 @@ in
> 
>        preStart = ''
>          ${optionalString (cfg.cookie != "") ''
> -            echo -n ${cfg.cookie} > ${cfg.dataDir}/.erlang.cookie
> -            chmod 600 ${cfg.dataDir}/.erlang.cookie
> +          install -m 600 <(echo -n ${cfg.cookie}) ${cfg.dataDir}/.erlang.cookie

`cfg.cookie` is in the store anyway, by being part of the `preStart` script, so this creates a false sense of security.
