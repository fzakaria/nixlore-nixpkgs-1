From: "MXfive" <MXfive@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: add shell completions
Date: Mon, 14 Jul 2025 05:47:34 +0000
Message-ID: <424987.rc2203897580@nixpkgs.nixlore.dev>
In-Reply-To: <424987.rc2203819554@nixpkgs.nixlore.dev>
References: <424987@nixpkgs.nixlore.dev> <424987.rc2203819554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424987#discussion_r2203897580
X-GitHub-Login: MXfive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -147,6 +147,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      mkdir -p $out/bin
>      install -Dm755 opencode $out/bin/opencode
> 
> +    installShellCompletion --cmd opencode \
> +      --bash <($out/bin/opencode completion bash) \
> +      --fish <($out/bin/opencode completion fish) \
> +      --zsh <($out/bin/opencode completion zsh)

Thanks, took this from another package that didn't have this.
