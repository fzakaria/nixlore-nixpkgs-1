From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trivy: add shell completions
Date: Tue, 21 Nov 2023 09:11:14 +0000
Message-ID: <268059.rc1400247575@nixpkgs.nixlore.dev>
In-Reply-To: <268059.rc1397610376@nixpkgs.nixlore.dev>
References: <268059@nixpkgs.nixlore.dev> <268059.rc1397610376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268059#discussion_r1400247575
X-GitHub-Login: 06kellyjac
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

Because pname can be `open-broadcaster-software` then the executable can be `obs` for example 

As a note meta.mainProgram will default to pname so you only need to set it if there is an exception.
