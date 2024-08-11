From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-gamble: init at 2.9.0
Date: Sun, 11 Aug 2024 15:09:51 +0000
Message-ID: <332592.rc1713005597@nixpkgs.nixlore.dev>
In-Reply-To: <332592.patch.59cd5ef4eca2@nixpkgs.nixlore.dev>
References: <332592@nixpkgs.nixlore.dev> <332592.patch.59cd5ef4eca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332592#discussion_r1713005597
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-gamble/package.nix b/pkgs/by-name/gi/git-gamble/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  nativeBuildInputs = [ installShellFiles ];
> +  postInstall = ''
> +    export PATH="$PATH:$out/bin/"
> +
> +    sh ./script/generate_completion.sh target/release/shell_completions/
> +    installShellCompletion --bash target/release/shell_completions/git-gamble.bash
> +    installShellCompletion --fish target/release/shell_completions/git-gamble.fish
> +    installShellCompletion --zsh target/release/shell_completions/_git-gamble

I think this can be simplified as follows:
```suggestion
    installShellCompletion --cmd git-gamble \
      --bash target/release/shell_completions/git-gamble.bash \
      --fish target/release/shell_completions/git-gamble.fish \
      --zsh target/release/shell_completions/_git-gamble
```
