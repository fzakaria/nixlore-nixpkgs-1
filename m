From: "stgraber" <stgraber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus: install all shell completions
Date: Wed, 03 Jan 2024 15:20:32 +0000
Message-ID: <278484.rc1440575506@nixpkgs.nixlore.dev>
In-Reply-To: <278484.rc1440516811@nixpkgs.nixlore.dev>
References: <278484@nixpkgs.nixlore.dev> <278484.rc1440516811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278484#discussion_r1440575506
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

Yeah, that's the longer term plan, been meaning to look into that for a few years now, if you have some time to spare, we'd definitely welcome the PR :)
