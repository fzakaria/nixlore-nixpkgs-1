From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exercism: install shell completions
Date: Sun, 29 Dec 2024 18:08:27 +0000
Message-ID: <369128.rc1899172509@nixpkgs.nixlore.dev>
In-Reply-To: <369128.patch.01f52b42e8f8@nixpkgs.nixlore.dev>
References: <369128@nixpkgs.nixlore.dev> <369128.patch.01f52b42e8f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369128#discussion_r1899172509
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exercism/package.nix b/pkgs/by-name/ex/exercism/package.nix
> @@ -22,8 +23,17 @@ buildGoModule rec {
> [...]
> +
>    passthru.updateScript = nix-update-script { };
> 
> +  postInstall = ''
> +    installShellCompletion --cmd exercism \
> +      --bash < shell/exercism_completion.bash \
> +      --fish < shell/exercism.fish \
> +      --zsh < shell/exercism_completion.zsh

```suggestion
      --bash shell/exercism_completion.bash \
      --fish shell/exercism.fish \
      --zsh shell/exercism_completion.zsh
```
