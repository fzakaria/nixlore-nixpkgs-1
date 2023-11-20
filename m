From: "twz123" <twz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trivy: add shell completions
Date: Mon, 20 Nov 2023 10:05:44 +0000
Message-ID: <268059.rc1398947871@nixpkgs.nixlore.dev>
In-Reply-To: <268059.rc1397610376@nixpkgs.nixlore.dev>
References: <268059@nixpkgs.nixlore.dev> <268059.rc1397610376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268059#discussion_r1398947871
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

I've copied this approach from #225363, so I thought it's an accepted pattern, in a way. I'm mostly concerned about cross-compiling stuff from x86_64 -> X. I see why you're asking, however, in this specific case of trivy, that check wouldn't be relevant, since AFAIU it wouldn't unblock any host/build platform combination which would not already be working without it. Trivy can probably be compiled on every platform that's supported by Go, and without having Go available on the build platform, cross-compiling wouldn't be possible anyways.
