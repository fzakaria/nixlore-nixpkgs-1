From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: add zsh completion
Date: Mon, 19 May 2025 19:28:48 +0000
Message-ID: <408749.rc2096356759@nixpkgs.nixlore.dev>
In-Reply-To: <408749.patch.0200335e0871@nixpkgs.nixlore.dev>
References: <408749@nixpkgs.nixlore.dev> <408749.patch.0200335e0871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408749#discussion_r2096356759
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-cli/package.nix b/pkgs/by-name/bi/bitwarden-cli/package.nix
> @@ -74,12 +74,15 @@ buildNpmPackage rec {
> [...]
> -    rm -rf $out/lib/node_modules/@bitwarden/clients/node_modules/{@bitwarden,.bin}
> -  '';
> +  postInstall =
> +    ''
> +      # The @bitwarden modules are actually npm workspaces inside the source tree, which
> +      # leave dangling symlinks behind. They can be safely removed, because their source is
> +      # bundled via webpack and thus not needed at run-time.
> +      rm -rf $out/lib/node_modules/@bitwarden/clients/node_modules/{@bitwarden,.bin}''

```suggestion
      rm -rf $out/lib/node_modules/@bitwarden/clients/node_modules/{@bitwarden,.bin}
    ''
```
