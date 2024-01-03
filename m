From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus: install all shell completions
Date: Wed, 03 Jan 2024 15:16:25 +0000
Message-ID: <278484.rc1440570794@nixpkgs.nixlore.dev>
In-Reply-To: <278484.rc1440516811@nixpkgs.nixlore.dev>
References: <278484@nixpkgs.nixlore.dev> <278484.rc1440516811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278484#discussion_r1440570794
X-GitHub-Login: adamcstephens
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

Hmm, maybe we can move that logic to cobra dynamic completion instead? Then all shells could benefit. https://github.com/spf13/cobra/blob/main/site/content/completions/_index.md#dynamic-completion-of-nouns
