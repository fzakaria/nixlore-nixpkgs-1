From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Fri, 12 Apr 2024 09:19:33 +0000
Message-ID: <296461.rc1562287339@nixpkgs.nixlore.dev>
In-Reply-To: <296461.patch.f4ab77543498@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev> <296461.patch.f4ab77543498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1562287339
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/conda/default.nix b/pkgs/development/python-modules/conda/default.nix
> @@ -1,38 +1,83 @@
> [...]
> +    ''--set-default CONDA_ENVS_PATH "${defaultEnvPath}"''
> +    ''--set-default CONDA_PKGS_DIRS "${defaultPkgPath}"''
> +  ];
>  
> -  # No tests
> -  doCheck = false;
> +  # menuinst is currently not packaged
> +  pythonRemoveDeps = optionals (!hostPlatform.isWindows) [ "menuinst" ];

Why not remove it on all platforms?
