From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/{ollama,open-webui}: minor service update
Date: Wed, 05 Jun 2024 06:25:23 +0000
Message-ID: <317286.rc1627047519@nixpkgs.nixlore.dev>
In-Reply-To: <317286.rc1626990213@nixpkgs.nixlore.dev>
References: <317286@nixpkgs.nixlore.dev> <317286.rc1626990213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317286#discussion_r1627047519
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -78,11 +78,11 @@ in
>          '';
>        };
>        port = lib.mkOption {
> -        type = types.nullOr types.ints.u16;
> +        type = types.port;

nah, it's fine, I just made it like that when I split `listenAddress` because I was worried that _someone_ would eventually have some need to set just the host without the port, which it didn't support at first until I thought of making `port` nullable.

If you genuinely think it's unnecessary, I honestly would rather remove the added complexity it introduces.
