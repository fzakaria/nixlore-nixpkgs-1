From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redocly-cli: 1.6.0 -> 1.12.0, rename to redocly
Date: Wed, 01 May 2024 21:58:51 +0000
Message-ID: <304094.rc1586870249@nixpkgs.nixlore.dev>
In-Reply-To: <304094.patch.390a5cde6ade@nixpkgs.nixlore.dev>
References: <304094@nixpkgs.nixlore.dev> <304094.patch.390a5cde6ade@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304094#discussion_r1586870249
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redocly/package.nix b/pkgs/by-name/re/redocly/package.nix
> @@ -32,24 +34,25 @@ buildNpmPackage rec {
> [...]
>        --set-default CI true # Silence update messages
> -  '';
>  
> -  installCheckPhase = ''
> -    runHook preInstallCheck
> -    $out/bin/redocly-cli --version
> -    runHook postInstallCheck
> +    # Symlink for backwards compatibility. Remove after deprecation.

```suggestion
    # Symlink for backwards compatibility. Remove after NixOS 23.11
```
