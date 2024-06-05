From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/{ollama,open-webui}: minor service update
Date: Wed, 05 Jun 2024 05:40:18 +0000
Message-ID: <317286.rc1626990213@nixpkgs.nixlore.dev>
In-Reply-To: <317286.patch.c54890e22636@nixpkgs.nixlore.dev>
References: <317286@nixpkgs.nixlore.dev> <317286.patch.c54890e22636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317286#discussion_r1626990213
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

`services.ollama.port` was intentionally made nullable so `OLLAMA_HOST` could be set to just a host without a port, in case that's ever useful to someone. Why was this removed?

Also, this should be changed as well if you want to completely remove the code for null port:
``` diff
# line 135
environment = cfg.environmentVariables // {
   HOME = cfg.home;
   OLLAMA_MODELS = cfg.models;
-  OLLAMA_HOST =
-    if cfg.port == null then
-      cfg.host
-    else
-      "${cfg.host}:${toString cfg.port}";
+  OLLAMA_HOST = "${cfg.host}:${toString cfg.port}";
```
