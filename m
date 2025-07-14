From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: add shell completions
Date: Mon, 14 Jul 2025 12:23:31 +0000
Message-ID: <424987.rc2204766746@nixpkgs.nixlore.dev>
In-Reply-To: <424987.patch.687e2d9ac086@nixpkgs.nixlore.dev>
References: <424987@nixpkgs.nixlore.dev> <424987.patch.687e2d9ac086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424987#discussion_r2204766746
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -147,6 +149,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> 
> +    ${lib.optionalString installShellCompletions ''
> +      installShellCompletion --cmd opencode \
> +        --bash <($out/bin/opencode completion bash) \
> +        --fish <($out/bin/opencode completion fish) \
> +        --zsh <($out/bin/opencode completion zsh)
> +    ''}
> +

Also, I would add this to `postInstall`.
