From: "EricTheMagician" <EricTheMagician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Sun, 17 Mar 2024 00:32:18 +0000
Message-ID: <296461.rc1527380674@nixpkgs.nixlore.dev>
In-Reply-To: <296461.rc1527379718@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev> <296461.rc1527379718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1527380674
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/conda/default.nix b/pkgs/development/python-modules/conda/default.nix
> @@ -1,38 +1,62 @@
> [...]
> +  # menuinst is a dependency that is only needed on Windows
> +  postPatch = ''
> +    sed -i ./pyproject.toml -e '/menuinst/d'
> +  '';
> +  makeWrapperArgs = [
> +    "--set CONDA_EXE ${placeholder "out"}/bin/conda"
> +    ''--set CONDA_ENVS_PATH "~/.conda/envs/"''
> +    ''--set CONDA_PKGS_DIRS "~/.conda/pkgs/"''

1. I didn't know that was an option. I'll look into it.
2. I didn't think that was possible. I'll have look in to doing this.
