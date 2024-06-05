From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero-beta: 7.0.0-65 -> 7.0.0-83
Date: Wed, 05 Jun 2024 15:02:12 +0000
Message-ID: <313107.rc1627957260@nixpkgs.nixlore.dev>
In-Reply-To: <313107.patch.573f27b24c65@nixpkgs.nixlore.dev>
References: <313107@nixpkgs.nixlore.dev> <313107.patch.573f27b24c65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313107#discussion_r1627957260
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotero-beta/package.nix b/pkgs/by-name/zo/zotero-beta/package.nix
> @@ -2,104 +2,60 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://download.zotero.org/client/beta/${version}.65%2Bb047f3d90/Zotero-${version}.65%2Bb047f3d90_linux-x86_64.tar.bz2";
> -    hash = "sha256-e7T/hvb8bFb4hkouihBkgqUu4ugYoUMHNVKxh0r/WUM=";
> -  };
> +  src =
> +    let
> +      escapedVersion = builtins.replaceStrings ["+"] ["%2B"] version;

```suggestion
      escapedVersion = lib.replaceStrings ["+"] ["%2B"] version;
```
