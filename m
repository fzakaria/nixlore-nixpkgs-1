From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optinix: init at 0.1.1
Date: Fri, 19 Jul 2024 22:26:51 +0000
Message-ID: <326261.rc1685062102@nixpkgs.nixlore.dev>
In-Reply-To: <326261.r2189451619@nixpkgs.nixlore.dev>
References: <326261@nixpkgs.nixlore.dev> <326261.r2189451619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326261#discussion_r1685062102
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/optinix/default.nix b/pkgs/tools/misc/optinix/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    installShellCompletion --cmd optinix \
> +      --bash <($out/bin/optinix completion bash) \
> +      --fish <($out/bin/optinix completion fish) \
> +      --zsh <($out/bin/optinix completion zsh)
> +  '';
> +
> +  meta = with lib; {
> +    description = "A CLI tool for searching options in Nix, written in Go, powered by the bubbletea framework for TUI.";

According to [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes) `meta.description` should be short and factual, mentioning the implementation language and used TUI framework feels a bit too verbose.
If you believe that is important information, please consider adding `meta.longDescription`:
```suggestion
    description = "Tool for searching options in Nix";
```
