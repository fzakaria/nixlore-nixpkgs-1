From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-ofi-nccl: new package at 1.13.2
Date: Sat, 28 Feb 2026 23:49:50 +0000
Message-ID: <374089.rc2868030621@nixpkgs.nixlore.dev>
In-Reply-To: <374089.patch.3f808a879ce9@nixpkgs.nixlore.dev>
References: <374089@nixpkgs.nixlore.dev> <374089.patch.3f808a879ce9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374089#discussion_r2868030621
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-ofi-nccl/package.nix b/pkgs/by-name/aw/aws-ofi-nccl/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +      libfabric as a network provider while running NVIDIA's NCCL
> +      based applications.
> +    '';
> +    homepage = "https://github.com/aws/aws-ofi-nccl";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ sielicki ];
> +    platforms = cudaPackages.nccl.meta.platforms;
> +  };

Please add `meta.description`

```suggestion
  meta = {
    description = "";
    longDescription = ''
      AWS OFI NCCL is a plug-in which enables EC2 developers to use
      libfabric as a network provider while running NVIDIA's NCCL
      based applications.
    '';
    homepage = "https://github.com/aws/aws-ofi-nccl";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ sielicki ];
    platforms = cudaPackages.nccl.meta.platforms;
  };
```
