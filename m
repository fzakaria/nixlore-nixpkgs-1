From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: move `loadModels` script into a separate service
Date: Thu, 15 Aug 2024 23:45:20 +0000
Message-ID: <334903.rc1719122074@nixpkgs.nixlore.dev>
In-Reply-To: <334903.rc1718724877@nixpkgs.nixlore.dev>
References: <334903@nixpkgs.nixlore.dev> <334903.rc1718724877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334903#discussion_r1719122074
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

> Oh, are you saying that is handled by a daemon, rather than by the processes spawned by `ollama pull`?

Yes, the models are downloaded by the service (`ollama serve`); `ollama pull` just tells the service to download a model via http request. However, I don't necessarily know if the ollama server implements any safety checks to prevent rate-limiting.

> I meant weights downloaded into the store using a fixed-ouput derivation (fod).

Ah, yes; I do think that would be nicer, but it seems quite difficult given that the model can potentially change at any time. I'm not sure if there's any practical way to make it work, unless I'm misunderstanding how or where the models are being hosted.

As far as I understand, the model files are hosted on ollama's web servers, and only the most recent version is kept. That doesn't play well with fixed-output derivations. And it's probably not worth re-hosting all of the models just to be able to keep old versions around, given how large they are.
