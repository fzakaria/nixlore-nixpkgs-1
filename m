From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Tue, 28 May 2024 21:56:56 +0000
Message-ID: <268378.rc1617933987@nixpkgs.nixlore.dev>
In-Reply-To: <268378.patch.82d76ad78c5f@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.patch.82d76ad78c5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1617933987
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +    scipy
> +    psutil
> +    tqdm
> +  ] ++ (builtins.concatMap (node: node.dependencies) customNodes)));
> +
> +  executable = writers.writeDashBin "comfyui" ''
> +    cd $out && \
> +    ${pythonEnv}/bin/python comfyui \

Was `comfyui` meant to be a module name (as when used with `-m ...`)? These are ideally done using pyproject.toml and `entrypoints`
