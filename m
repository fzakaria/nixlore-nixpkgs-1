From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: move `loadModels` script into a separate service
Date: Thu, 15 Aug 2024 18:33:17 +0000
Message-ID: <334903.rc1718831542@nixpkgs.nixlore.dev>
In-Reply-To: <334903.rc1718724877@nixpkgs.nixlore.dev>
References: <334903@nixpkgs.nixlore.dev> <334903.rc1718724877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334903#discussion_r1718831542
X-GitHub-Login: abysssol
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

> This could get the user rate-limited by upstream, since all of these `pull`s start simultaneously without any batching

I would think that the ollama service itself would manage these connections in a way that's compatible with the model servers, since both are controlled by the same developers? This probably needs investigation, though.

> If we're looking for alternatives, one would be to make this a template job

An interesting idea, I'll look into it. I'm not familiar with template units, so it may take a while.

> static models as FODs

I don't know what `static model` or `FOD` refers to; could you explain?
