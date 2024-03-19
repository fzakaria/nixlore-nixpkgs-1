From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Tue, 19 Mar 2024 06:53:12 +0000
Message-ID: <296461.rc1529822275@nixpkgs.nixlore.dev>
In-Reply-To: <296461.patch.f4ab77543498@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev> <296461.patch.f4ab77543498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1529822275
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/conda/default.nix b/pkgs/development/python-modules/conda/default.nix
> @@ -1,38 +1,77 @@
> [...]
> +    ''--set-default CONDA_ENVS_PATH "${CONDA_ENVS_PATH}"''
> +    ''--set-default CONDA_PKGS_DIRS "${CONDA_PKGS_DIRS}"''
> +  ];
>  
> -  # No tests
> -  doCheck = false;
> +  # menuinst is only really needed on windows
> +  pythonRemoveDeps = [ "menuinst" ];

The platforms situation could be communicated via `optionals hostPlatform.isWindows`. The comment could then explain that menuinst is broken/unpackaged/whatever is the reason we can't provide it
