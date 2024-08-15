From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: move `loadModels` script into a separate service
Date: Thu, 15 Aug 2024 23:11:59 +0000
Message-ID: <334903.rc1719101180@nixpkgs.nixlore.dev>
In-Reply-To: <334903.rc1718724877@nixpkgs.nixlore.dev>
References: <334903@nixpkgs.nixlore.dev> <334903.rc1718724877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334903#discussion_r1719101180
X-GitHub-Login: SomeoneSerge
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

> ollama service itself would manage these connections in a way that's compatible with the model servers, since both are controlled by the same developers?

Oh, are you saying that is handled by a daemon, rather than by the processes spawned by `ollama pull`?

> I don't know what static model or FOD refers to; could you explain?

I meant weights downloaded into the store using a fixed-ouput derivation (fod). I think we brought this up before maybe at https://gist.github.com/309d4e26fdf0af328968cfcfac33347e#file-llama-2-7b-nix-L43-L53
