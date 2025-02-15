From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-cli: 2025.1.2 -> 2025.1.3
Date: Sat, 15 Feb 2025 13:11:58 +0000
Message-ID: <381564.rc1957115628@nixpkgs.nixlore.dev>
In-Reply-To: <381564.patch.7502af5e8629@nixpkgs.nixlore.dev>
References: <381564@nixpkgs.nixlore.dev> <381564.patch.7502af5e8629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381564#discussion_r1957115628
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-cli/package.nix b/pkgs/by-name/bi/bitwarden-cli/package.nix
> @@ -72,6 +69,13 @@ buildNpmPackage rec {
> [...]
>    '';
>  
> +  postInstall = ''
> +    # Remove the @bitwarden modules as they are broken (but unused) symlinks
> +    rm -rf $out/lib/node_modules/@bitwarden/clients/node_modules/@bitwarden
> +    # Remove .bin directory as it contains broken symlinks
> +    rm -rf $out/lib/node_modules/@bitwarden/clients/node_modules/.bin
> +  '';

```suggestion
  postInstall = ''
    # The @bitwarden modules are actually npm workspaces inside the source tree, which
    # leave dangling symlinks behind. They can be safely removed, because their source is
    # bundled via webpack and thus not needed at run-time.
    rm -rf $out/lib/node_modules/@bitwarden/clients/node_modules/{@bitwarden,.bin}
  '';
```
