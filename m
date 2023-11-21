From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Tue, 21 Nov 2023 22:15:18 +0000
Message-ID: <268378.rc1401275299@nixpkgs.nixlore.dev>
In-Reply-To: <268378.patch.82d76ad78c5f@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.patch.82d76ad78c5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1401275299
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +    echo "Setting up custom nodes"
> +    ln -s ${customNodesCollection} $out/custom_nodes
> +    echo "Copying executable script"
> +    cp ${executable}/bin/comfyui $out/bin/comfyui
> +    substituteInPlace $out/bin/comfyui --replace "\$out" "$out"
> +    echo "Patching python code..."
> +    substituteInPlace $out/folder_paths.py --replace "if not os.path.exists(input_directory):" "if False:"
> +    substituteInPlace $out/nodes.py --replace "os.listdir(custom_node_path)" "os.listdir(os.path.realpath(custom_node_path))"

It's very much desirable to submit a PR fixing these crimes upstream, and include the patch linking the PR here
