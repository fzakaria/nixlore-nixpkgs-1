From: "malteneuss" <malteneuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add nextjs ollama llm UI frontend for Ollama
Date: Tue, 28 May 2024 13:54:52 +0000
Message-ID: <313146.rc1617291830@nixpkgs.nixlore.dev>
In-Reply-To: <313146.patch.8a05b4f8d4be@nixpkgs.nixlore.dev>
References: <313146@nixpkgs.nixlore.dev> <313146.patch.8a05b4f8d4be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313146#discussion_r1617291830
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

True. Although now that i think about it, i don't believe it would work if systemd picks a random port, because to configure e.g. nginx as a reverse-proxy, you need to determine the port to forward to at Nix build time (so beforehand). So, i would keep the default port for now the same as the upstream project does (for nextjs-ollama-llm-ui its port 3000)
