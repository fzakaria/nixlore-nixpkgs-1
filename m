From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-sim: init at 0.3.5
Date: Thu, 10 Oct 2024 14:15:01 +0000
Message-ID: <347640.rc1795528905@nixpkgs.nixlore.dev>
In-Reply-To: <347640.patch.226f9c8f73ba@nixpkgs.nixlore.dev>
References: <347640@nixpkgs.nixlore.dev> <347640.patch.226f9c8f73ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347640#discussion_r1795528905
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/git-dummy/default.nix b/pkgs/development/python-modules/git-dummy/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''
> +    for shell in bash fish zsh; do
> +      $out/bin/git-dummy --show-completion $shell > git-dummy.$shell
> +      installShellCompletion git-dummy.$shell
> +    done

```suggestion
    installShellCompletion --cmd git-dummy \
      --bash <($out/bin/git-dummy --show-completion bash)
      --fish <($out/bin/git-dummy --show-completion fish)
      --zsh <($out/bin/git-dummy --show-completion zsh)
```
