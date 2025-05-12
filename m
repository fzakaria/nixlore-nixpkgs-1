From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init at unstable-2025-04-26
Date: Mon, 12 May 2025 16:08:08 +0000
Message-ID: <402112.rc2085014678@nixpkgs.nixlore.dev>
In-Reply-To: <402112.rc2083234770@nixpkgs.nixlore.dev>
References: <402112@nixpkgs.nixlore.dev> <402112.rc2083234770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402112#discussion_r2085014678
X-GitHub-Login: SuperSandro2000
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

yeah, not that important. I was trying to condense the bigger script block a bit but one one very long line is also not great. Maybe a wildcard but details in the end.
