From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: move `loadModels` script into a separate service
Date: Fri, 16 Aug 2024 13:56:16 +0000
Message-ID: <334903.rc1719881791@nixpkgs.nixlore.dev>
In-Reply-To: <334903.rc1718724877@nixpkgs.nixlore.dev>
References: <334903@nixpkgs.nixlore.dev> <334903.rc1718724877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334903#discussion_r1719881791
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -255,14 +260,44 @@ in
> [...]
> +          for job in $(jobs -p); do
> +            wait $job
> +            exit_code="$?"
> +
> +            if [ "$exit_code" != 0 ]; then
> +              exit "$exit_code"
> +            fi
> +          done

> In that case, as an alternative, wouldn't it be cleaner to create one Systemd service per download?

Would this be a good or a bad idea?
