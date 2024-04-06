From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] local-ai: inherit cudaSupport from config
Date: Sat, 06 Apr 2024 06:07:49 +0000
Message-ID: <301780.rc1554532228@nixpkgs.nixlore.dev>
In-Reply-To: <301780.patch.9e43c8b1bcce@nixpkgs.nixlore.dev>
References: <301780@nixpkgs.nixlore.dev> <301780.patch.9e43c8b1bcce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301780#discussion_r1554532228
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4372,6 +4372,10 @@ with pkgs;
>      inherit (config) cudaSupport;
>    };
>  
> +  local-ai = callPackage ../by-name/lo/local-ai/package.nix {
> +    with_cublas = config.cudaSupport;

please move this line into the package definition.
