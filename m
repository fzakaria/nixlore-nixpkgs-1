From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add package sm64coopdx
Date: Tue, 24 Sep 2024 22:49:32 +0000
Message-ID: <344305.rc1774179652@nixpkgs.nixlore.dev>
In-Reply-To: <344305.patch.c78e67859b42@nixpkgs.nixlore.dev>
References: <344305@nixpkgs.nixlore.dev> <344305.patch.c78e67859b42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344305#discussion_r1774179652
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sm64ex/generic.nix b/pkgs/games/sm64ex/generic.nix
> @@ -68,16 +65,21 @@ stdenv.mkDerivation rec {
> [...]
> +      longDescription =
> +        extraMeta.description or "Super Mario 64 port based off of decompilation"
> +        + "\n"
> +        + ''
> +          Note that you must supply a baserom yourself to extract assets from.
> +          If you are not using an US baserom, you must overwrite the "region" attribute with either "eu" or "jp".
> +          If you would like to use patches sm64ex distributes as makeflags, add them to the "compileFlags" attribute.
> +        '';

```suggestion
      longDescription = ''
        ${extraMeta.description or "Super Mario 64 port based off of decompilation"}
        
        Note that you must supply a baserom yourself to extract assets from.
        If you are not using an US baserom, you must overwrite the "region" attribute with either "eu" or "jp".
        If you would like to use patches sm64ex distributes as makeflags, add them to the "compileFlags" attribute.
      '';
```
