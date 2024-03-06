From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Assorted minor perf improvements
Date: Wed, 06 Mar 2024 18:44:36 +0000
Message-ID: <292964.rc1514983189@nixpkgs.nixlore.dev>
In-Reply-To: <292964.rc1510328259@nixpkgs.nixlore.dev>
References: <292964@nixpkgs.nixlore.dev> <292964.rc1510328259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292964#discussion_r1514983189
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -541,9 +541,13 @@ rec {
> [...]
> +  escapeNixIdentifier =
> +    let
> +      matchIdentifier = match "[a-zA-Z_][a-zA-Z0-9_'-]*";
> +    in
> +    s:
>      # Regex from https://github.com/NixOS/nix/blob/d048577909e383439c2549e849c5c2f2016c997e/src/libexpr/lexer.l#L91
> -    if match "[a-zA-Z_][a-zA-Z0-9_'-]*" s != null
> +    if matchIdentifier s != null

Oh I was kind of wondering the same in https://github.com/NixOS/nixpkgs/pull/292945 (which I just merged). Was assuming that @adisbladis checked it to actually be effective, so I'd like confirmation of this too.
