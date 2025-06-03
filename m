From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 18:39:05 +0000
Message-ID: <406740.rc2124641456@nixpkgs.nixlore.dev>
In-Reply-To: <406740.patch.72ed55c84f7e@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.patch.72ed55c84f7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2124641456
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/default.nix b/pkgs/development/cuda-modules/_cuda/db/default.nix
> @@ -1,65 +1,74 @@
> [...]
> +    }
> +    // {
> +      inherit intreeManifests;
> +    };
> +  errors = builtins.concatMap (
> +    { assertion, message }: lib.optionals (!assertion) [ message ]
> +  ) evaluated.config.assertions;
> +  error = if errors == [ ] then null else lib.concatStringsSep "\n" errors;

Doesn't something similar to this already exist in cudaLib?
