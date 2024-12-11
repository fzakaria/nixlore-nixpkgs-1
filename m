From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: add shell completions
Date: Wed, 11 Dec 2024 14:25:08 +0000
Message-ID: <364155.rc1880298004@nixpkgs.nixlore.dev>
In-Reply-To: <364155.patch.1e284fa5382a@nixpkgs.nixlore.dev>
References: <364155@nixpkgs.nixlore.dev> <364155.patch.1e284fa5382a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364155#discussion_r1880298004
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -150,6 +213,11 @@ rustPlatform.buildRustPackage {
>      PREFIX=$out make install
>      ${lib.optionalString (!enableShared) "rm $out/lib/*.so{,.*}"}
>      ${lib.optionalString (!enableStatic) "rm $out/lib/*.a"}
> +
> +    mkdir -p $out/share/{bash-completion/completions,fish/vendor_completions.d,zsh/site-functions}
> +    $out/bin/tree-sitter complete --shell bash > $out/share/bash-completion/completions/tree-sitter
> +    $out/bin/tree-sitter complete --shell fish > $out/share/fish/vendor_completions.d/tree-sitter.fish
> +    $out/bin/tree-sitter complete --shell zsh > $out/share/zsh/site-functions/_tree-sitter

```suggestion
  '' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    installShellCompletion --cmd tree-sitter \
      --bash <($out/bin/tree-sitter complete --shell bash) \
      --fish <($out/bin/tree-sitter complete --shell fish) \
      --zsh <($out/bin/tree-sitter complete --shell zsh)
```
