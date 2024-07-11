From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs/installShellFiles: document how to not break cross-compilation
Date: Thu, 11 Jul 2024 16:18:14 +0000
Message-ID: <326016.rc1674311414@nixpkgs.nixlore.dev>
In-Reply-To: <326016.rc1671696821@nixpkgs.nixlore.dev>
References: <326016@nixpkgs.nixlore.dev> <326016.rc1671696821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326016#discussion_r1674311414
X-GitHub-Login: SFrijters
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

I don't have a strong opinion either way, just trying to tie all the discussions in various places together (and hopefully the bikeshedding will converge on something).

Separate question: why is this in `preFixup`? Is that because it's before wrapping happens?
