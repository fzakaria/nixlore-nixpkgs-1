From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: discourage overrideAttrs within Nixpkgs
Date: Thu, 03 Jul 2025 18:31:30 +0000
Message-ID: <421201.rc2183491311@nixpkgs.nixlore.dev>
In-Reply-To: <421201.rc2178473104@nixpkgs.nixlore.dev>
References: <421201@nixpkgs.nixlore.dev> <421201.rc2178473104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421201#discussion_r2183491311
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -454,6 +454,23 @@ See the Nixpkgs manual for more details on [standard meta-attributes](https://ni
>  
>  Import From Derivation can be worked around in some cases by committing generated intermediate files to version control and reading those instead.
>  
> +## `overrideAttrs` and `overridePythonAttrs`
> +
> +Please do not introduce new uses of `overrideAttrs` or `overridePythonAttrs` in Nixpkgs.

Here's an example:
https://github.com/NixOS/nixpkgs/blob/30db6016864bfb4174f093606bf1e147e0011a84/pkgs/top-level/python-packages.nix#L3189-L3197
I prefer to keep using `overridePythonAttrs` here because we'll soon get rid of `cython_3_1` again and I don't want to go back an forth between a normal expression and one that uses a "function that can build multiple versions of the package".
I also don't see why this situation would be unique to Python packages, see e.g.
https://github.com/NixOS/nixpkgs/blob/30db6016864bfb4174f093606bf1e147e0011a84/pkgs/by-name/ni/nim-unwrapped-2_0/package.nix#L8-L10
