From: "twz123" <twz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trivy: add shell completions
Date: Mon, 20 Nov 2023 12:08:08 +0000
Message-ID: <268059.rc1399112572@nixpkgs.nixlore.dev>
In-Reply-To: <268059.rc1397610376@nixpkgs.nixlore.dev>
References: <268059@nixpkgs.nixlore.dev> <268059.rc1397610376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268059#discussion_r1399112572
X-GitHub-Login: twz123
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

Will do! Just curious, what's the rationale not to use pname?
