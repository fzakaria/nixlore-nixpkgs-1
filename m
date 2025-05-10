From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init at unstable-2025-04-26
Date: Sat, 10 May 2025 18:07:46 +0000
Message-ID: <402112.rc2083260386@nixpkgs.nixlore.dev>
In-Reply-To: <402112.rc2083235027@nixpkgs.nixlore.dev>
References: <402112@nixpkgs.nixlore.dev> <402112.rc2083235027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402112#discussion_r2083260386
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
> @@ -0,0 +1,164 @@
> [...]
> +
> +  modelPathsFile = writeTextFile {
> +    name = "extra_model_paths.yaml";
> +    text = (lib.generators.toYAML { } config-data);
> +  };
> +
> +  pythonEnv = (
> +    python312.withPackages (

We need to use 3.12 explicitly for comfy
