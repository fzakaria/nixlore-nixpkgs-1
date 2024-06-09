From: "malteneuss" <malteneuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add nextjs ollama llm UI frontend for Ollama
Date: Sun, 09 Jun 2024 12:11:03 +0000
Message-ID: <313146.rc1632253692@nixpkgs.nixlore.dev>
In-Reply-To: <313146.rc1632221538@nixpkgs.nixlore.dev>
References: <313146@nixpkgs.nixlore.dev> <313146.rc1632221538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313146#discussion_r1632253692
X-GitHub-Login: malteneuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextjs-ollama-llm-ui.nix b/nixos/modules/services/web-apps/nextjs-ollama-llm-ui.nix
> @@ -0,0 +1,87 @@
> [...]
> +  pkgs,
> +  lib,
> +  ...
> +}:
> +let
> +  cfg = config.services.nextjs-ollama-llm-ui;
> +  # we have to override the URL to a Ollama service here, because it gets baked into the web app.
> +  nextjs-ollama-llm-ui = cfg.package.override { ollamaUrl = "https://ollama.lambdablob.com"; };

Yep, this slipped through. It will be fixed with the next release https://github.com/NixOS/nixpkgs/pull/315184
