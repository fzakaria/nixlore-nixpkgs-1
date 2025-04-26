From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doxide: init at version 0.9.0
Date: Sat, 26 Apr 2025 10:20:52 +0000
Message-ID: <398458.rc2061252171@nixpkgs.nixlore.dev>
In-Reply-To: <398458.patch.8136edaec22e@nixpkgs.nixlore.dev>
References: <398458@nixpkgs.nixlore.dev> <398458.patch.8136edaec22e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398458#discussion_r2061252171
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doxide/package.nix b/pkgs/by-name/do/doxide/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  postUnpack = ''
> +    mkdir -p contrib
> +    rm -rf contrib/glob
> +    ln -s ${glob} contrib/glob
> +    rm -rf contrib/CLI11
> +    ln -s ${cli11} contrib/CLI11
> +    rm -rf contrib/tree-sitter
> +    ln -s ${tree_sitter} contrib/tree-sitter

Any way you could use [pkgs/development/tools/parsing/tree-sitter/grammars/default.nix](https://github.com/NixOS/nixpkgs/blob/572f3865251ee0f44db163d7e3b5d72f24cef30d/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix#L14)?
