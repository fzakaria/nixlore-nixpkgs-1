From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multiqc: 1.28 -> 1.29
Date: Sun, 01 Jun 2025 07:39:38 +0000
Message-ID: <412392.rc2118838537@nixpkgs.nixlore.dev>
In-Reply-To: <412392.rc2118236390@nixpkgs.nixlore.dev>
References: <412392@nixpkgs.nixlore.dev> <412392.rc2118236390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412392#discussion_r2118838537
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multiqc/package.nix b/pkgs/by-name/mu/multiqc/package.nix
> @@ -30,6 +30,15 @@ python3Packages.buildPythonApplication rec {
> [...]
>  
> +  # Multiqc cannot remove temporary directories in some case.
> +  # Default is 10 retries, lower it to 2
> +  postPatch = ''
> +    substituteInPlace multiqc/utils/util_functions.py \
> +      --replace-fail \
> +        "max_retries: int = 10", \
> +        "max_retries: int = 2",

Good catch, that's what happens when you do it too quickly...
