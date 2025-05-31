From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multiqc: 1.28 -> 1.29
Date: Sat, 31 May 2025 20:37:49 +0000
Message-ID: <412392.rc2118236390@nixpkgs.nixlore.dev>
In-Reply-To: <412392.patch.fd230b25b24d@nixpkgs.nixlore.dev>
References: <412392@nixpkgs.nixlore.dev> <412392.patch.fd230b25b24d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412392#discussion_r2118236390
X-GitHub-Login: GaetanLepage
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

```suggestion
        "max_retries: int = 10," \
        "max_retries: int = 2,"
```
