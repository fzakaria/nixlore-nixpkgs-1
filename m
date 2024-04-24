From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] private-gpt: init at 0.5.0
Date: Wed, 24 Apr 2024 14:39:12 +0000
Message-ID: <305586.rc1578009771@nixpkgs.nixlore.dev>
In-Reply-To: <305586.rc1577819802@nixpkgs.nixlore.dev>
References: <305586@nixpkgs.nixlore.dev> <305586.rc1577819802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305586#discussion_r1578009771
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/private-gpt/default.nix b/pkgs/development/python-modules/private-gpt/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +    llama-index-core
> +    llama-index-readers-file
> +    python-multipart
> +    pyyaml
> +    transformers
> +    uvicorn
> +    watchdog
> +  ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);

At the NixOS level, you could have an `model` option of `type.enum ( [ "ollama" "huggingface" "openai" ])`, and depending on the model selected, bring in the related optional dependencies.

My assumption is that these packages would be very large....
