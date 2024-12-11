From: "ribru17" <ribru17@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: add shell completions
Date: Wed, 11 Dec 2024 17:33:34 +0000
Message-ID: <364155.rc1880626135@nixpkgs.nixlore.dev>
In-Reply-To: <364155.rc1880298004@nixpkgs.nixlore.dev>
References: <364155@nixpkgs.nixlore.dev> <364155.rc1880298004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364155#discussion_r1880626135
X-GitHub-Login: ribru17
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

Thanks for the suggestion. Must I also add `installShellFiles` to `nativeBuildInputs`? The docs make it look like maybe this is required but I just wanted to double check
