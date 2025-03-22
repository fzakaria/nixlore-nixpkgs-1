From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tree-sitter-grammars: Enable grammar testing
Date: Sat, 22 Mar 2025 21:39:51 +0000
Message-ID: <391520.rc2008946124@nixpkgs.nixlore.dev>
In-Reply-To: <391520.patch.a709b70b896d@nixpkgs.nixlore.dev>
References: <391520@nixpkgs.nixlore.dev> <391520.patch.a709b70b896d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391520#discussion_r2008946124
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammar.nix b/pkgs/development/tools/parsing/tree-sitter/grammar.nix
> @@ -34,6 +36,21 @@ stdenv.mkDerivation ({
> [...]
> +  nativeCheckInputs = [
> +      writableTmpDirAsHomeHook
> +  ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    # HOME is needed because tree-sitter needs a writable home folder

Comment should go with `writableTmpDirAsHomeHook`.
