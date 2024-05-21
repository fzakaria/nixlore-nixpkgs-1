From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add nextjs ollama llm UI frontend for Ollama
Date: Tue, 21 May 2024 09:41:12 +0000
Message-ID: <313146.rc1607990504@nixpkgs.nixlore.dev>
In-Reply-To: <313146.patch.8a05b4f8d4be@nixpkgs.nixlore.dev>
References: <313146@nixpkgs.nixlore.dev> <313146.patch.8a05b4f8d4be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313146#discussion_r1607990504
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextjs-ollama-llm-ui/package.nix b/pkgs/by-name/ne/nextjs-ollama-llm-ui/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  #######################3
> +  preBuild = ''
> +    # We have to pass and bake in the Ollama URL into the package
> +    echo "NEXT_PUBLIC_OLLAMA_URL=${ollamaUrl}" > .env
> +
> +    # Replace the google fonts with a local copy from nixpkgs
> +    cp "${
> +      google-fonts.override { fonts = [ "Inter" ]; }

We have a specific package for inter font no need to pull in google fonts for just one font

```suggestion
      inter
```
