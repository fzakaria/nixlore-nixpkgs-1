From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: move `loadModels` script into a separate service
Date: Thu, 15 Aug 2024 17:08:09 +0000
Message-ID: <334903.rc1718724877@nixpkgs.nixlore.dev>
In-Reply-To: <334903.patch.5f17f87a7f52@nixpkgs.nixlore.dev>
References: <334903@nixpkgs.nixlore.dev> <334903.patch.5f17f87a7f52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334903#discussion_r1718724877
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

I don't really understand this part. First time I see the `jobs` command.

Also, I'm wondering if there would be an easier way to do that. I have the feeling that this is overly complex... or maybe it's just because I'm surprised to see this implementation.
