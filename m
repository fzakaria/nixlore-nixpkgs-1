From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trivy: add shell completions
Date: Fri, 17 Nov 2023 16:54:31 +0000
Message-ID: <268059.rc1397610376@nixpkgs.nixlore.dev>
In-Reply-To: <268059.patch.5db0106ca317@nixpkgs.nixlore.dev>
References: <268059@nixpkgs.nixlore.dev> <268059.patch.5db0106ca317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268059#discussion_r1397610376
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/trivy/default.nix b/pkgs/tools/admin/trivy/default.nix
> @@ -29,9 +32,22 @@ buildGoModule rec {
> [...]
> +    in
> +    ''
> +      installShellCompletion --cmd ${pname} \
> +        --bash <(${trivy}/bin/${pname} completion bash) \
> +        --fish <(${trivy}/bin/${pname} completion fish) \
> +        --zsh <(${trivy}/bin/${pname} completion zsh)
> +    '';
> +

I guess if you're going that far to not break the build, then perhaps also check that `buildPackages.trivy` can actually be built/isn't broken?

I usually just see people drop the shell completions when cross-compiling.
