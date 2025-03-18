From: "Tillerino" <Tillerino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: use new completions
Date: Tue, 18 Mar 2025 18:32:48 +0000
Message-ID: <388788.rc2001738450@nixpkgs.nixlore.dev>
In-Reply-To: <388788.rc1990374578@nixpkgs.nixlore.dev>
References: <388788@nixpkgs.nixlore.dev> <388788.rc1990374578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388788#discussion_r2001738450
X-GitHub-Login: Tillerino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -239,9 +239,9 @@ rec {
> [...]
>        # completion (cli)
> -      installShellCompletion --bash ./contrib/completion/bash/docker
> -      installShellCompletion --fish ./contrib/completion/fish/docker.fish
> -      installShellCompletion --zsh  ./contrib/completion/zsh/_docker
> +      installShellCompletion --bash --name docker <($out/bin/docker completion bash)
> +      installShellCompletion --fish --name docker.fish <($out/bin/docker completion fish)
> +      installShellCompletion --zsh --name _docker <($out/bin/docker completion zsh)
>      '';

I'm a little lost here as to what exactly the protocol is. Should I just apply this change to the PR? Do you just want to take over?
