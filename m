From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alphafold3: init at 3.0.0-unstable-2024-12-20
Date: Thu, 02 Jan 2025 15:31:36 +0000
Message-ID: <370254.rc1900993209@nixpkgs.nixlore.dev>
In-Reply-To: <370254.rc1900965633@nixpkgs.nixlore.dev>
References: <370254@nixpkgs.nixlore.dev> <370254.rc1900965633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370254#discussion_r1900993209
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax-triton/default.nix b/pkgs/development/python-modules/jax-triton/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  # require CUDA supported jax
> +  dontUsePythonImportsCheck = !cudaSupport;
> +
> +  pythonImportsCheck = [ "jax_triton" ];
> +
> +  # require GPU access
> +  doCheck = false;
> +

python builder sets `update-python-libraries`, so it is not necessary.
