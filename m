From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] argc: support cross-compilation
Date: Sun, 28 Apr 2024 14:18:35 +0000
Message-ID: <305729.rc1582186582@nixpkgs.nixlore.dev>
In-Reply-To: <305729.rc1582071750@nixpkgs.nixlore.dev>
References: <305729@nixpkgs.nixlore.dev> <305729.rc1582071750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305729#discussion_r1582186582
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argc/package.nix b/pkgs/by-name/ar/argc/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +    PATH="$INSTALL_SHELL_FILE_PATH" installShellCompletion --cmd argc \
> +      --bash <(argc --argc-completions bash) \
> +      --fish <(argc --argc-completions fish) \
> +      --zsh <(argc --argc-completions zsh)
> +  '';
> +
> +  disallowedRequisites = lib.optional (!canExecuteHost) argc.__spliced.buildHost or argc;

Address by adding an argument `argcNative`.
