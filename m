From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter-grammars: refactor grammar sources
Date: Fri, 23 May 2025 16:30:23 +0000
Message-ID: <408414.rc2104989548@nixpkgs.nixlore.dev>
In-Reply-To: <408414.patch.9bfc2e203bf0@nixpkgs.nixlore.dev>
References: <408414@nixpkgs.nixlore.dev> <408414.patch.9bfc2e203bf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408414#discussion_r2104989548
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/build-grammar.nix b/pkgs/development/tools/parsing/tree-sitter/build-grammar.nix
> @@ -0,0 +1,122 @@
> [...]
> +        cd ${location}
> +      ''
> +      + lib.optionalString generate ''
> +        tree-sitter generate
> +      '';
> +
> +    # When both scanner.{c,cc} exist, we should not link both since they may be the same but in
> +    # different languages. Just randomly prefer C++ if that happens.

This has always irked me - upstream also deprecated C++ last year (https://github.com/tree-sitter/tree-sitter/pull/3602), nvim-treesitter already removed it on `main` as well: https://github.com/nvim-treesitter/nvim-treesitter/commit/a8f5641ab3c8fbdfd1e454821ab34fc7db2c2651

We might want to drop C++ support as well.
