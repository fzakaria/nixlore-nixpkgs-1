From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mamba-ssm: init at 2.2.2
Date: Fri, 13 Sep 2024 01:31:27 +0000
Message-ID: <341195.rc1758004952@nixpkgs.nixlore.dev>
In-Reply-To: <341195.patch.4337d63f1fae@nixpkgs.nixlore.dev>
References: <341195@nixpkgs.nixlore.dev> <341195.patch.4337d63f1fae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341195#discussion_r1758004952
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mamba-ssm/default.nix b/pkgs/development/python-modules/mamba-ssm/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  ];
> +
> +  env = {
> +    MAMBA_FORCE_BUILD = "TRUE";
> +  } // lib.optionalAttrs cudaSupport { CUDA_HOME = "${lib.getDev cudaPackages.cuda_nvcc}"; };
> +
> +  pythonImportsCheck = [ "mamba_ssm" ];
> +

Please enable tests.
