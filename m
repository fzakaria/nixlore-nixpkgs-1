From: "malteneuss" <malteneuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add nextjs ollama llm UI frontend for Ollama
Date: Fri, 24 May 2024 13:36:26 +0000
Message-ID: <313146.rc1613499344@nixpkgs.nixlore.dev>
In-Reply-To: <313146.patch.8a05b4f8d4be@nixpkgs.nixlore.dev>
References: <313146@nixpkgs.nixlore.dev> <313146.patch.8a05b4f8d4be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313146#discussion_r1613499344
X-GitHub-Login: malteneuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextjs-ollama-llm-ui.nix b/nixos/modules/services/web-apps/nextjs-ollama-llm-ui.nix
> @@ -0,0 +1,87 @@
> [...]
> +          See https://wiki.nixos.org/wiki/Nginx for instructions on how to set up a reverse-proxy.
> +        '';
> +      };
> +
> +      port = lib.mkOption {
> +        type = lib.types.port;
> +        default = 3000;
> +        example = 3000;

We would need something like systemd's "DynamicUser" feature that just picks one new, unique one, but for ports. For NixOS modules i don't care about the port if my servicce sits behind a nginx reverse-proxy. Do you know about such a feature?
