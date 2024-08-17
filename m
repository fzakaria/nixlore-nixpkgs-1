From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: move `loadModels` script into a separate service
Date: Sat, 17 Aug 2024 08:50:07 +0000
Message-ID: <334903.rc1720742720@nixpkgs.nixlore.dev>
In-Reply-To: <334903.rc1718724877@nixpkgs.nixlore.dev>
References: <334903@nixpkgs.nixlore.dev> <334903.rc1718724877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334903#discussion_r1720742720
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

Fair enough, you have my point of view.

If you think this is the best option, then fine for me.
