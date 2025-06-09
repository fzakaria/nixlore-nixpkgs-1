From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagelfar: 1.3.3 -> 1.3.5
Date: Mon, 09 Jun 2025 18:30:32 +0000
Message-ID: <405941.rc2136248894@nixpkgs.nixlore.dev>
In-Reply-To: <405941.patch.224c1760b6ad@nixpkgs.nixlore.dev>
References: <405941@nixpkgs.nixlore.dev> <405941.patch.224c1760b6ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405941#discussion_r2136248894
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nagelfar/package.nix b/pkgs/by-name/na/nagelfar/package.nix
> @@ -1,18 +1,18 @@
> [...]
> -  version = "1.3.3";
> +  version = "1.3.5";
>  
> -  src = fetchzip {
> -    url = "https://sourceforge.net/projects/nagelfar/files/Rel_133/nagelfar133.tar.gz";
> -    sha256 = "sha256-bdH53LSOKMwq53obVQitl7bpaSpwvMce8oJgg/GKrg0=";
> +  src = fetchurl {
> +    url = "https://sourceforge.net/projects/nagelfar/files/Rel_135/nagelfar135.tar.gz";

```suggestion
    url = "https://sourceforge.net/projects/nagelfar/files/Rel_${lib.replaceString "." "" version}/nagelfar${lib.replaceString "." "" version}.tar.gz";
```
