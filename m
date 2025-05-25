From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter-grammars: refactor grammar sources
Date: Sun, 25 May 2025 09:08:45 +0000
Message-ID: <408414.rc2106135937@nixpkgs.nixlore.dev>
In-Reply-To: <408414.rc2104989548@nixpkgs.nixlore.dev>
References: <408414@nixpkgs.nixlore.dev> <408414.rc2104989548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408414#discussion_r2106135937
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

Fair enough. I knew that those lines were in nixpkgs before, just wanted to flag them as perhaps warranting a cleanup; but I see your point of doing the refactor first and then dropping unsupported grammars in a later commit.
