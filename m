From: "ryota2357" <ryota2357@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-json-languageserver: migrate from nodePackages
Date: Thu, 26 Jun 2025 08:41:12 +0000
Message-ID: <418336.rc2168528849@nixpkgs.nixlore.dev>
In-Reply-To: <418336.rc2168135148@nixpkgs.nixlore.dev>
References: <418336@nixpkgs.nixlore.dev> <418336.rc2168135148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418336#discussion_r2168528849
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-json-languageserver/package.nix b/pkgs/by-name/vs/vscode-json-languageserver/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  dontNpmBuild = true;
> +
> +  postInstall = ''
> +    ln -s $out/bin/${finalAttrs.pname} $out/bin/vscode-json-language-server
> +  '';
> +
> +  meta = {

added `mainProgram = "vscode-json-languageserver";`.
