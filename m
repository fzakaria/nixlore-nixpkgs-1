From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] private-gpt: init at 0.5.0
Date: Wed, 24 Apr 2024 14:34:09 +0000
Message-ID: <305586.rc1578001545@nixpkgs.nixlore.dev>
In-Reply-To: <305586.rc1577819802@nixpkgs.nixlore.dev>
References: <305586@nixpkgs.nixlore.dev> <305586.rc1577819802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305586#discussion_r1578001545
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/private-gpt/default.nix b/pkgs/development/python-modules/private-gpt/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +    llama-index-core
> +    llama-index-readers-file
> +    python-multipart
> +    pyyaml
> +    transformers
> +    uvicorn
> +    watchdog
> +  ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);

If the packages are "useful in most cases" without the optional dependencies, I would leave them off.

If the package is "only useful when some or all of the optional dependencies are present", then I would leave what you currently have
