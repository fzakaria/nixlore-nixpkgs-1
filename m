From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tlrc: init at 1.7.1
Date: Tue, 07 Nov 2023 17:04:28 +0000
Message-ID: <265908.rc1385263488@nixpkgs.nixlore.dev>
In-Reply-To: <265908.patch.882f864a0ab5@nixpkgs.nixlore.dev>
References: <265908@nixpkgs.nixlore.dev> <265908.patch.882f864a0ab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265908#discussion_r1385263488
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlrc/package.nix b/pkgs/by-name/tl/tlrc/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  postInstall = ''
> +    installManPage tldr.1
> +
> +    installShellCompletion \
> +      --name tldr --bash $releaseDir/build/tlrc-*/out/tldr.bash \
> +      --zsh $releaseDir/build/tlrc-*/out/_tldr \
> +      --fish $releaseDir/build/tlrc-*/out/tldr.fish

Formatting nitpick, as aligning the arguments makes it more readable:

```suggestion
    installShellCompletion --name tldr \
      --bash $releaseDir/build/tlrc-*/out/tldr.bash \
      --zsh $releaseDir/build/tlrc-*/out/_tldr \
      --fish $releaseDir/build/tlrc-*/out/tldr.fish
```
