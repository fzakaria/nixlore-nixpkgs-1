From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter-grammars: refactor grammar sources
Date: Wed, 11 Jun 2025 13:01:07 +0000
Message-ID: <408414.rc2140074917@nixpkgs.nixlore.dev>
In-Reply-To: <408414.rc2104989548@nixpkgs.nixlore.dev>
References: <408414@nixpkgs.nixlore.dev> <408414.rc2104989548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408414#discussion_r2140074917
X-GitHub-Login: kimburgess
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

https://github.com/NixOS/nixpkgs/issues/415851
