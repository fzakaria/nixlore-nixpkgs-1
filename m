From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloudquery: init at 6.11.2
Date: Fri, 20 Dec 2024 11:04:11 +0000
Message-ID: <357718.rc1893803638@nixpkgs.nixlore.dev>
In-Reply-To: <357718.patch.d5a20c03aa47@nixpkgs.nixlore.dev>
References: <357718@nixpkgs.nixlore.dev> <357718.patch.d5a20c03aa47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357718#discussion_r1893803638
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudquery/package.nix b/pkgs/by-name/cl/cloudquery/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +        --bash <($out/bin/cloudquery completion bash) \
> +        --fish <($out/bin/cloudquery completion fish) \
> +        --zsh <($out/bin/cloudquery completion zsh)
> +    '';
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];

After updating to 6.12.9 `--version` will print `cloudquery version development`, making the build fail with `versionCheckHook` because it can't find the the version number. I guess by adding some `ldflags` this can be fixed.
