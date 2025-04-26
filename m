From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doxide: init at version 0.9.0
Date: Sat, 26 Apr 2025 13:29:57 +0000
Message-ID: <398458.rc2061312616@nixpkgs.nixlore.dev>
In-Reply-To: <398458.rc2061252171@nixpkgs.nixlore.dev>
References: <398458@nixpkgs.nixlore.dev> <398458.rc2061252171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398458#discussion_r2061312616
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

Ah I see, thanks for the clarification, maybe we want to add a comment to explain these bits, in order to other people not to be confused? Something simple like "doxide requires tree-sitter source"
