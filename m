From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init at unstable-2025-04-26
Date: Mon, 12 May 2025 16:07:13 +0000
Message-ID: <402112.rc2085013334@nixpkgs.nixlore.dev>
In-Reply-To: <402112.patch.6a0b8a54a725@nixpkgs.nixlore.dev>
References: <402112@nixpkgs.nixlore.dev> <402112.patch.6a0b8a54a725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402112#discussion_r2085013334
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +    ln -s ${inputPath} $out/input
> +    ln -s ${outputPath} $out/output
> +    mkdir -p $out/${tempPath}
> +    ln -snf ${customNodesCollection} $out/custom_nodes
> +    cp ${executable}/bin/comfyui $out/bin/comfyui
> +    substituteInPlace $out/bin/comfyui --replace "\$out" "$out"
> +    substituteInPlace $out/folder_paths.py --replace 'os.path.join(base_path, "temp")' '"${tempPath}"'
> +    substituteInPlace $out/folder_paths.py --replace 'os.path.join(base_path, "user")' '"${userPath}"'

```suggestion
    substituteInPlace $out/folder_paths.py \
      --replace 'os.path.join(base_path, "temp")' '"${tempPath}"' \
      --replace 'os.path.join(base_path, "user")' '"${userPath}"'
```
