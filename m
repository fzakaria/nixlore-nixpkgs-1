From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvimpager: 0.12.0 -> 0.13.0
Date: Thu, 23 May 2024 12:49:09 +0000
Message-ID: <313251.rc1611635918@nixpkgs.nixlore.dev>
In-Reply-To: <313251.patch.eff2e77eee92@nixpkgs.nixlore.dev>
References: <313251@nixpkgs.nixlore.dev> <313251.patch.eff2e77eee92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313251#discussion_r1611635918
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nvimpager/default.nix b/pkgs/tools/misc/nvimpager/default.nix
> @@ -25,18 +25,17 @@ stdenv.mkDerivation rec {
> [...]
> +  # or on macOS
> +  preCheck = let
> +    exclude-tags = "nix,v10" + lib.strings.optionalString stdenv.isDarwin ",mac";
>    in ''
> -    runHook preCheck
> -    make test BUSTED='busted --output TAP --exclude-tags=${exclude-tags}'
> -    runHook postCheck
> +    checkFlagsArray+=('BUSTED=busted --output TAP --exclude-tags=${exclude-tags}')

```suggestion
    checkFlagsArray+=('BUSTED=busted --output TAP --exclude-tags=${"nix,v10" + lib.optionalString stdenv.isDarwin ",mac"}')
```
