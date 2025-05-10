From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init at unstable-2025-04-26
Date: Sat, 10 May 2025 18:14:31 +0000
Message-ID: <402112.rc2083261485@nixpkgs.nixlore.dev>
In-Reply-To: <402112.rc2083234407@nixpkgs.nixlore.dev>
References: <402112@nixpkgs.nixlore.dev> <402112.rc2083234407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402112#discussion_r2083261485
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
> @@ -0,0 +1,164 @@
> [...]
> +    substituteInPlace $out/bin/comfyui --replace "\$out" "$out"
> +    echo "Patching python code..."
> +    substituteInPlace $out/folder_paths.py --replace 'os.path.join(base_path, "temp")' '"${tempPath}"'
> +    substituteInPlace $out/folder_paths.py --replace 'os.path.join(base_path, "user")' '"${userPath}"'
> +    runHook postInstall
> +  '';
> +
> +  # outputs = ["" "extra_model_paths.yaml" "inputs" "outputs"];

I can remove this, I don't think it's needed. A relic from the previous PR
