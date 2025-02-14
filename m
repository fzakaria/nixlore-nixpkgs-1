From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-cli: 2025.1.2 -> 2025.1.3
Date: Fri, 14 Feb 2025 21:23:35 +0000
Message-ID: <381564.rc1956733199@nixpkgs.nixlore.dev>
In-Reply-To: <381564.rc1954873065@nixpkgs.nixlore.dev>
References: <381564@nixpkgs.nixlore.dev> <381564.rc1954873065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381564#discussion_r1956733199
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-cli/package.nix b/pkgs/by-name/bi/bitwarden-cli/package.nix
> @@ -72,6 +69,13 @@ buildNpmPackage rec {
>      shopt -u globstar
>    '';
>  
> +  postInstall = ''
> +    # Remove the @bitwarden modules as they are broken (but unused) symlinks
> +    rm -rf $out/lib/node_modules/@bitwarden/clients/node_modules/@bitwarden

Hmm, even removing this somehow doesn't work.

```
       > ERROR: noBrokenSymlinks: the symlink /nix/store/7kf38agf18p5dibm30kd7f4pzy57saww-bitwarden-cli-2025.1.3/lib/node_modules/@bitwarden/clients/node_modules/.bin/bw points to a missing target /nix/store/7kf38agf18p5dibm30kd7f4pzy57saww-bitwarden-cli-2025.1.3/lib/node_modules/@bitwarden/clients/node_modules/@bitwarden/cli/build/bw.js
       > ERROR: noBrokenSymlinks: the symlink /nix/store/7kf38agf18p5dibm30kd7f4pzy57saww-bitwarden-cli-2025.1.3/lib/node_modules/@bitwarden/clients/node_modules/@bitwarden/cli points to a missing target /nix/store/7kf38agf18p5dibm30kd7f4pzy57saww-bitwarden-cli-2025.1.3/lib/node_modules/@bitwarden/clients/apps/cli
       > ERROR: noBrokenSymlinks: found 2 dangling symlinks and 0 reflexive symlinks
```

These files are still being created. These errors are resolved when `dontNpmPrune = true;`, but this adds 30+s build time. I'm not exactly sure what is happening inside `npm-install-hook.sh`.

I'd rather go for the current solution :sweat_smile:
