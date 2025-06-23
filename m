From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.safetensors: 0.5.2 -> 0.6.0
Date: Mon, 23 Jun 2025 21:22:19 +0000
Message-ID: <419232.rc2162555070@nixpkgs.nixlore.dev>
In-Reply-To: <419232.patch.d30cf51b8940@nixpkgs.nixlore.dev>
References: <419232@nixpkgs.nixlore.dev> <419232.patch.d30cf51b8940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419232#discussion_r2162555070
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/safetensors/default.nix b/pkgs/development/python-modules/safetensors/default.nix
> @@ -26,23 +26,27 @@
> [...]
> -    inherit pname src sourceRoot;
> -    hash = "sha256-hjV2cfS/0WFyAnATt+A8X8sQLzQViDzkNI7zN0ltgpU=";
> +  cargoDeps = rustPlatform.importCargoLock {
> +    lockFile = ./Cargo.lock;
>    };
>  
> +  postPatch = ''
> +    ls -al

`ls -al` was left in commit
