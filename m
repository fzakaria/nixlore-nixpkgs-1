From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Ollama-webui package and service for Mixtral
Date: Thu, 18 Jan 2024 14:07:26 +0000
Message-ID: <275448.rc1457492319@nixpkgs.nixlore.dev>
In-Reply-To: <275448.patch.d48979f4e62d@nixpkgs.nixlore.dev>
References: <275448@nixpkgs.nixlore.dev> <275448.patch.d48979f4e62d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275448#discussion_r1457492319
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ollama-webui.nix b/nixos/modules/services/web-apps/ollama-webui.nix
> @@ -0,0 +1,94 @@
> [...]
> +      after = [ "network.target" ];
> +
> +      serviceConfig = let
> +        cors-arg = if cfg.cors_origins == null then "" else "--cors='" + cfg.cors_origin +"'";
> +      in {
> +        ExecStart = "${cfg.ollama-webui-package}/bin/ollama-webui --port ${toString cfg.port} ${cors-arg}";
> +        DynamicUser = "true";
> +        Type = "simple";

just for information the default type is simple for services is simple. I'm not sure how I feel about having it written explicitely, if you prefer it that way, feel free to keep it.
