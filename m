From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-identity: init at 1.1.1
Date: Tue, 08 Oct 2024 14:49:33 +0000
Message-ID: <340786.rc1792030292@nixpkgs.nixlore.dev>
In-Reply-To: <340786.patch.98722542d9a6@nixpkgs.nixlore.dev>
References: <340786@nixpkgs.nixlore.dev> <340786.patch.98722542d9a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340786#discussion_r1792030292
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-identity/package.nix b/pkgs/by-name/gi/git-identity/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin $out/share/man/man1 $out/share/bash-completion/completions $out/share/zsh/site-functions
> +    cp git-identity $out/bin/git-identity
> +    cp git-identity.1 $out/share/man/man1/
> +    cp git-identity.bash-completion $out/share/bash-completion/completions/git-identity-completion.bash
> +    cp git-identity.zsh-completion $out/share/zsh/site-functions/_git-identity

```suggestion
    mkdir -p $out/bin
    cp git-identity $out/bin/git-identity
    installManPage git-identity.1
    installShellCompletion --cmd git-identity \
      --bash git-identity.bash-completion \
      --zsh git-identity.zsh-completion
```
