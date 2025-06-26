From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-json-languageserver: migrate from nodePackages
Date: Thu, 26 Jun 2025 05:21:42 +0000
Message-ID: <418336.rc2168134855@nixpkgs.nixlore.dev>
In-Reply-To: <418336.patch.0af8fecc28c7@nixpkgs.nixlore.dev>
References: <418336@nixpkgs.nixlore.dev> <418336.patch.0af8fecc28c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418336#discussion_r2168134855
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-json-languageserver/package.nix b/pkgs/by-name/vs/vscode-json-languageserver/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    tsc -p .
> +    runHook postBuild
> +  '';
> +
> +  dontNpmBuild = true;
> +
> +  postInstall = ''
> +    ln -s $out/bin/${finalAttrs.pname} $out/bin/vscode-json-language-server

Please don't use the pname attribute, use string literals.
