From: "Ryex" <Ryex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doxide: init at version 0.9.0
Date: Sat, 26 Apr 2025 12:25:25 +0000
Message-ID: <398458.rc2061280992@nixpkgs.nixlore.dev>
In-Reply-To: <398458.rc2061252171@nixpkgs.nixlore.dev>
References: <398458@nixpkgs.nixlore.dev> <398458.rc2061252171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398458#discussion_r2061280992
X-GitHub-Login: Ryex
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

actually no. doxide directly includes c source files (not headers) from it's treesitter submodule
