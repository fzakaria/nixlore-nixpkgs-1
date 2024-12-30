From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter: use new darwin SDK pattern & improve patches
Date: Mon, 30 Dec 2024 03:55:47 +0000
Message-ID: <369292.rc1899259650@nixpkgs.nixlore.dev>
In-Reply-To: <369292.patch.c100a3fc1311@nixpkgs.nixlore.dev>
References: <369292@nixpkgs.nixlore.dev> <369292.patch.c100a3fc1311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369292#discussion_r1899259650
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -174,33 +172,18 @@ rustPlatform.buildRustPackage {
> [...]
>      (substitute {
> -      src = ./fix-paths.patch;
> -      substitutions = [
> -        "--subst-var-by"
> -        "emcc"
> -        "${emscripten}/bin/emcc"
> -      ];
> +      src = ./remove-web-interface.patch;

thanks, this is much cleaner to follow than sed statements.
