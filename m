From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] 4.3.9 -> 4.3.10
Date: Tue, 11 Mar 2025 20:30:59 +0000
Message-ID: <389069.rc1990086843@nixpkgs.nixlore.dev>
In-Reply-To: <389069.patch.51e633893c87@nixpkgs.nixlore.dev>
References: <389069@nixpkgs.nixlore.dev> <389069.patch.51e633893c87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389069#discussion_r1990086843
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
> @@ -6,12 +6,21 @@
> [...]
> +  format = "pyproject";
>  
>    # Project has no unit tests
>    doCheck = false;
>  
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace 'rich~=13.7.1' 'rich>=13.7.1'

use `pythonRelaxDeps` instead.
