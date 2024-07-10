From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs/installShellFiles: document how to not break cross-compilation
Date: Wed, 10 Jul 2024 22:08:16 +0000
Message-ID: <326016.rc1673107127@nixpkgs.nixlore.dev>
In-Reply-To: <326016.rc1671696821@nixpkgs.nixlore.dev>
References: <326016@nixpkgs.nixlore.dev> <326016.rc1671696821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326016#discussion_r1673107127
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/installShellFiles.section.md b/doc/hooks/installShellFiles.section.md
> @@ -17,11 +17,38 @@ The `installShellCompletion` function takes one or more paths to shell completio
> [...]
>      installShellCompletion --cmd foobar \
>        --bash <($out/bin/foobar --bash-completion) \
>        --fish <($out/bin/foobar --fish-completion) \
>        --zsh <($out/bin/foobar --zsh-completion)
>    '';
>  }
>  ```
> +

I cannot quite follow the reasoning in this thread though. Qemu is not that bad to have in your build closure. It should be already compiled anyway. But I think it's harder to test, so I personally prefer if contributor at least remove this completion for cross compilation.
