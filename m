From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init at unstable-2025-04-26
Date: Sat, 10 May 2025 18:07:13 +0000
Message-ID: <402112.rc2083260326@nixpkgs.nixlore.dev>
In-Reply-To: <402112.rc2083234770@nixpkgs.nixlore.dev>
References: <402112@nixpkgs.nixlore.dev> <402112.rc2083234770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402112#discussion_r2083260326
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
> @@ -0,0 +1,164 @@
> [...]
> +    echo "Preparing bin folder"
> +    mkdir -p $out/bin/
> +    echo "Copying comfyui files"
> +    # These copies everything over but test/ci/github directories.  But it's not
> +    # very future-proof.  This can lead to errors such as "ModuleNotFoundError:
> +    # No module named 'app'" when new directories get added (which has happened
> +    # at least once).  Investigate if we can just copy everything.
> +    cp -r $src/app $out/

I guess I can put it in one long line if you want but imo it's far more readable this way
