From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exo: init at
Date: Fri, 04 Oct 2024 17:53:50 +0000
Message-ID: <345352.rc1788089607@nixpkgs.nixlore.dev>
In-Reply-To: <345352.patch.10b646cecb20@nixpkgs.nixlore.dev>
References: <345352@nixpkgs.nixlore.dev> <345352.patch.10b646cecb20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345352#discussion_r1788089607
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exo/package.nix b/pkgs/by-name/ex/exo/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    repo = "exo";
> +    rev = "2654f290c3179aa143960e336e8985a8b6f6b72b";
> +    hash = "sha256-jaIeK3sn6Swi20DNnvDtSAIt3DXIN0OQDiozNUHqtjs=";
> +  };
> +
> +  build-system = with python3Packages; [ setuptools ];
> +
> +  pythonRelaxDeps = [

This will break immediately, e.g. in https://github.com/NixOS/nixpkgs/pull/346048. Please use
```suggestion
  pythonRelaxDeps = true;
```
