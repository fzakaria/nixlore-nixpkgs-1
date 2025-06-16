From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: use new completions
Date: Mon, 16 Jun 2025 11:55:36 +0000
Message-ID: <417218.rc2149787906@nixpkgs.nixlore.dev>
In-Reply-To: <417218.rc2149761585@nixpkgs.nixlore.dev>
References: <417218@nixpkgs.nixlore.dev> <417218.rc2149761585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417218#discussion_r2149787906
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -330,11 +332,15 @@ rec {
> [...]
> +          + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
>              # completion (cli)
> -            installShellCompletion --bash ./contrib/completion/bash/docker
> -            installShellCompletion --fish ./contrib/completion/fish/docker.fish
> -            installShellCompletion --zsh  ./contrib/completion/zsh/_docker
> +            installShellCompletion --bash --name docker <($out/bin/docker completion bash)
> +            installShellCompletion --fish --name docker.fish <($out/bin/docker completion fish)
> +            installShellCompletion --zsh --name _docker <($out/bin/docker completion zsh)

Yes, see [nixpkgs manual section for installShellCompletion](https://nixos.org/manual/nixpkgs/stable/#installshellfiles-installshellcompletion).
