From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender: use correct Python version
Date: Wed, 10 Jul 2024 07:16:04 +0000
Message-ID: <326044.rc1671742665@nixpkgs.nixlore.dev>
In-Reply-To: <326044.patch.36757e284c9a@nixpkgs.nixlore.dev>
References: <326044@nixpkgs.nixlore.dev> <326044.patch.36757e284c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326044#discussion_r1671742665
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -86,6 +86,7 @@
>  }:
>  
>  let
> +  python3Packages = python311Packages;
>    python3 = python3Packages.python;
>    pyPkgsOpenusd = python3Packages.openusd.override { withOsl = false; };

This should really be done using `packageOverrides`. But then we run into the splicing issue.
