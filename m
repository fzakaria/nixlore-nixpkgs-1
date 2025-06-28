From: "ryota2357" <ryota2357@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-css-languageserver: init at 1.101.2
Date: Sat, 28 Jun 2025 08:19:42 +0000
Message-ID: <420715.rc2173170401@nixpkgs.nixlore.dev>
In-Reply-To: <420715.patch.f8b642b431d6@nixpkgs.nixlore.dev>
References: <420715@nixpkgs.nixlore.dev> <420715.patch.f8b642b431d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420715#discussion_r2173170401
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-css-languageserver/package.nix b/pkgs/by-name/vs/vscode-css-languageserver/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  '';
> +
> +  dontNpmBuild = true;
> +
> +  postInstall = ''
> +    makeWrapper ${nodejs}/bin/node $out/bin/vscode-css-languageserver \
> +      --add-flags $out/lib/node_modules/vscode-css-languageserver/out/node/cssServerMain.js
> +    ln -s $out/bin/vscode-css-languageserver $out/bin/vscode-css-language-server

The official name is `vscode-css-languageserver`, but the hyphenated version `vscode-css-language-server` is commonly used by other tools (e.g., [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig), [vscode-language-servers-extracted](https://github.com/hrsh7th/vscode-langservers-extracted)).
