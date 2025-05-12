From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init at unstable-2025-04-26
Date: Mon, 12 May 2025 16:07:30 +0000
Message-ID: <402112.rc2085013756@nixpkgs.nixlore.dev>
In-Reply-To: <402112.rc2083234454@nixpkgs.nixlore.dev>
References: <402112@nixpkgs.nixlore.dev> <402112.rc2083234454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402112#discussion_r2085013756
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
> @@ -0,0 +1,164 @@
> [...]
> +    mkdir -p $out/${tempPath}
> +    echo "Setting up custom nodes"
> +    ln -snf ${customNodesCollection} $out/custom_nodes
> +    echo "Copying executable script"
> +    cp ${executable}/bin/comfyui $out/bin/comfyui
> +    substituteInPlace $out/bin/comfyui --replace "\$out" "$out"
> +    echo "Patching python code..."
> +    substituteInPlace $out/folder_paths.py --replace 'os.path.join(base_path, "temp")' '"${tempPath}"'

see https://github.com/NixOS/nixpkgs/pull/402112/files#r2085013334 for the example what I had in mind
