From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avalanche-cli: init at 1.9.2
Date: Sat, 28 Jun 2025 15:02:52 +0000
Message-ID: <420680.rc2173322351@nixpkgs.nixlore.dev>
In-Reply-To: <420680.rc2173146949@nixpkgs.nixlore.dev>
References: <420680@nixpkgs.nixlore.dev> <420680.rc2173146949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420680#discussion_r2173322351
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avalanche-cli/package.nix b/pkgs/by-name/av/avalanche-cli/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    mv $out/bin/avalanche-cli $out/bin/avalanche
> +
> +    ${lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +      installShellCompletion --cmd avalanche \
> +        --bash <($out/bin/avalanche completion bash) \
> +        --fish <($out/bin/avalanche completion fish) \
> +        --zsh <($out/bin/avalanche completion zsh)
> +    ''}

Nice, I need a better source for this one though, I would appreciate it if you have one to get a little bit more context.
