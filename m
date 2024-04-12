From: "EricTheMagician" <EricTheMagician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Fri, 12 Apr 2024 22:28:41 +0000
Message-ID: <296461.rc1563287980@nixpkgs.nixlore.dev>
In-Reply-To: <296461.rc1562287339@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev> <296461.rc1562287339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1563287980
X-GitHub-Login: EricTheMagician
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

It's because this is the more correct handling of upstream intentions. 
If someone did want to use conda on window installed through nix, they would have to package menuinst (amongst other things)
