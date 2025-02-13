From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-cli: 2025.1.2 -> 2025.1.3
Date: Thu, 13 Feb 2025 17:45:41 +0000
Message-ID: <381564.rc1954955881@nixpkgs.nixlore.dev>
In-Reply-To: <381564.rc1954873065@nixpkgs.nixlore.dev>
References: <381564@nixpkgs.nixlore.dev> <381564.rc1954873065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381564#discussion_r1954955881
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

I tried:

```
    rm -rf node_modules/@bitwarden/clients/node_modules/@bitwarden
    rm -rf node_modules/@bitwarden/clients/node_modules/.bin
```

but the dangling symlinks still pop up in $out.
