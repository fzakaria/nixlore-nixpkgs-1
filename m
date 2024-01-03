From: "stgraber" <stgraber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus: install all shell completions
Date: Wed, 03 Jan 2024 14:28:24 +0000
Message-ID: <278484.rc1440516811@nixpkgs.nixlore.dev>
In-Reply-To: <278484.patch.21b45f71677f@nixpkgs.nixlore.dev>
References: <278484@nixpkgs.nixlore.dev> <278484.patch.21b45f71677f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278484#discussion_r1440516811
X-GitHub-Login: stgraber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/incus-unwrapped/package.nix b/pkgs/by-name/in/incus-unwrapped/package.nix
> @@ -77,9 +86,13 @@ buildGoModule rec {
>      '';
> 
>    postInstall = ''
> -    installShellCompletion --bash --name incus ./scripts/bash/incus
> +    installShellCompletion --cmd incus \
> +      --bash <($out/bin/incus completion bash) \

You probably should use the separate bash completion for this one as ours knows how to complete instance names and a variety of other things.
