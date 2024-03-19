From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Tue, 19 Mar 2024 06:50:05 +0000
Message-ID: <296461.rc1529819586@nixpkgs.nixlore.dev>
In-Reply-To: <296461.patch.f4ab77543498@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev> <296461.patch.f4ab77543498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1529819586
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/conda/default.nix b/pkgs/development/python-modules/conda/default.nix
> @@ -1,38 +1,77 @@
> [...]
> +
> +  patches = [ ./0001-conda_exe.patch ];
> +  # menuinst is a dependency that is only needed on Windows
> +
> +  # default path to store conda environments
> +  CONDA_ENVS_PATH = "~/.conda/envs";
> +  # default path to store download conda packages
> +  CONDA_PKGS_DIRS = "~/.conda/pkgs";

Are they only used for `makeWrapperArgs` or is it also necessary to pass them as environment variables to the builder? In the former case, please move to a let-in expression
