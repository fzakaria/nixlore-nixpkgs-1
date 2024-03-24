From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: fix a symlink and use a smaller rocm path
Date: Sun, 24 Mar 2024 09:08:21 +0000
Message-ID: <298575.rc1536771748@nixpkgs.nixlore.dev>
In-Reply-To: <298575.patch.ea8ab5ba8ee6@nixpkgs.nixlore.dev>
References: <298575@nixpkgs.nixlore.dev> <298575.patch.ea8ab5ba8ee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298575#discussion_r1536771748
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ollama/default.nix b/pkgs/tools/misc/ollama/default.nix
> @@ -68,6 +68,10 @@ let
>        cudaPackages.cudatoolkit
>        cudaPackages.cuda_cudart
>      ];
> +    postBuild = ''
> +      rm "$out/lib64"

If it's a directory, shouldn't we use `-f` or eventually `-rf` ?
