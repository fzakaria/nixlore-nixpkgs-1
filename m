From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: use new completions
Date: Wed, 12 Mar 2025 01:08:04 +0000
Message-ID: <388788.rc1990374578@nixpkgs.nixlore.dev>
In-Reply-To: <388788.patch.d6e444b75e5d@nixpkgs.nixlore.dev>
References: <388788@nixpkgs.nixlore.dev> <388788.patch.d6e444b75e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388788#discussion_r1990374578
X-GitHub-Login: h7x4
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

I believe this would break cross builds. I've seen this pattern around, maybe it would fit here?
```nix
    let
      emulator = stdenv.hostPlatform.emulator buildPackages;
    in
      ''
        installShellCompletion --bash --name docker <("${emulator}" "$out/bin/docker" completion bash)
        installShellCompletion --fish --name docker.fish <("${emulator}" "$out/bin/docker" completion fish)
        installShellCompletion --zsh --name _docker <("${emulator}" "$out/bin/docker" completion zsh)
      '';
```
