From: "fazo96" <fazo96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Sun, 19 Nov 2023 10:11:12 +0000
Message-ID: <268378.rc1398370618@nixpkgs.nixlore.dev>
In-Reply-To: <268378.rc1398361011@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.rc1398361011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1398370618
X-GitHub-Login: fazo96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/comfyui/default.nix b/pkgs/applications/misc/comfyui/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    cp ${modelPathsFile} $out/extra_model_paths.yaml
> +    echo "Setting up input and output folders"
> +    ln -s ${inputPath} $out/input
> +    ln -s ${outputPath} $out/output
> +    ln -s ${customNodesPath} $out/custom_nodes
> +    echo "Copying executable script"
> +    cp ${executable}/bin/comfyui $out/bin/comfyui
> +    substituteInPlace $out/bin/comfyui --replace "\$out" "$out"

I added the runHook call, but I still need to substitute $out in the script otherwise it evaluates to empty string and doesn't work.
