From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regclient: add shell completions and fix version output
Date: Thu, 22 Feb 2024 20:13:35 +0000
Message-ID: <288146.rc1499885295@nixpkgs.nixlore.dev>
In-Reply-To: <288146.patch.ef0ed7684185@nixpkgs.nixlore.dev>
References: <288146@nixpkgs.nixlore.dev> <288146.patch.ef0ed7684185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288146#discussion_r1499885295
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/regclient/default.nix b/pkgs/development/tools/regclient/default.nix
> @@ -20,22 +27,56 @@ buildGoModule rec {
> [...]
> +        mkdir -p $bin/bin
> +        mv $out/bin/${bin} $bin/bin
> +        ln -s $bin/bin/${bin} $out/bin
> +
> +        $bin/bin/${bin} completion bash >${bin}.bash
> +        $bin/bin/${bin} completion fish >${bin}.fish
> +        $bin/bin/${bin} completion zsh >${bin}.zsh
> +        installShellCompletion ${bin}.{bash,fish,zsh}

```suggestion
        installShellCompletion --cmd ${bin} \
          --bash <($bin/bin/${bin} completion bash) \
          --fish <($bin/bin/${bin} completion fish) \
          --zsh <($bin/bin/${bin} completion zsh)
```
we can avoid creating the files
