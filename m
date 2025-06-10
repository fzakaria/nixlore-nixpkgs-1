From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 10 Jun 2025 21:13:41 +0000
Message-ID: <406740.rc2138777912@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2124641456@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2124641456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2138777912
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

`_mkFailedAssertionsString`: https://github.com/NixOS/nixpkgs/blob/aa416d1ff9033e772e12804f0a71be3fef60f0a2/pkgs/development/cuda-modules/_cuda/lib/assertions.nix#L67

You can then check if the resulting string is empty and go based on that (since it doesn't look like you're keeping `errors` around for anything in particular.
