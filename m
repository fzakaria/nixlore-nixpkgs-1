From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odin: dev-2025-01 -> dev-2025-04
Date: Wed, 07 May 2025 23:38:24 +0000
Message-ID: <404919.rc2078662582@nixpkgs.nixlore.dev>
In-Reply-To: <404919.patch.205cb9602bee@nixpkgs.nixlore.dev>
References: <404919@nixpkgs.nixlore.dev> <404919.patch.205cb9602bee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404919#discussion_r2078662582
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
> @@ -1,31 +1,35 @@
> [...]
>    patches = [
>      ./darwin-remove-impure-links.patch
>    ];
>  
> -  LLVM_CONFIG = "${llvmPackages.llvm.dev}/bin/llvm-config";
> +  postPatch = ''
> +    patchShebangs ./build_odin.sh
> +  '';

Why this wasn't required?
