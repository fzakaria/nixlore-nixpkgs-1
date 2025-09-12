From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mill: 0.12.14 -> 1.0.4
Date: Fri, 12 Sep 2025 10:47:30 +0000
Message-ID: <425108.rc2343824710@nixpkgs.nixlore.dev>
In-Reply-To: <425108.patch.914a3a6a1024@nixpkgs.nixlore.dev>
References: <425108@nixpkgs.nixlore.dev> <425108.patch.914a3a6a1024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425108#discussion_r2343824710
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mill/package.nix b/pkgs/by-name/mi/mill/package.nix
> @@ -1,21 +1,29 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://repo1.maven.org/maven2/com/lihaoyi/mill-dist/${finalAttrs.version}/mill-dist-${finalAttrs.version}.exe";
> -    hash = "sha256-2MyufFcgKH/bxVB83qXNESByAdgbzhyIHqAr36Bb9o0=";
> -  };
> +  src =
> +    let
> +      source = (lib.importJSON sourcesJSON)."${stdenvNoCC.system}";

```suggestion
      source = (lib.importJSON sourcesJSON)."${stdenvNoCC.hostPlatform.system}";
```
