From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dtv-scan-tables: update and migrate to by-name and finalAttrs
Date: Sun, 02 Jun 2024 14:45:31 +0000
Message-ID: <309331.rc1623464342@nixpkgs.nixlore.dev>
In-Reply-To: <309331.patch.66daba4ef0c3@nixpkgs.nixlore.dev>
References: <309331@nixpkgs.nixlore.dev> <309331.patch.66daba4ef0c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309331#discussion_r1623464342
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dt/dtv-scan-tables/package.nix b/pkgs/by-name/dt/dtv-scan-tables/package.nix
> @@ -4,13 +4,13 @@
> [...]
>    pname = "dtv-scan-tables";
> -  version = "2022-04-30-57ed29822750";
> +  version = "2024-03-24-7098bdd27548";
>  
>    src = fetchurl {
> -    url = "https://linuxtv.org/downloads/${pname}/${pname}-${version}.tar.bz2";
> -    hash = "sha256-amJoqjkkWTePo6E5IvwBWj+mP/gi9LDWTTPXE1Cm7J4=";
> +    url = "https://linuxtv.org/downloads/${finalAttrs.pname}/${finalAttrs.pname}-${finalAttrs.version}.tar.bz2";

```suggestion
    url = "https://linuxtv.org/downloads/dtv-scan-tables/dtv-scan-tables-${finalAttrs.version}.tar.bz2";
```
The url will always be wrong unless the string matches this exactly, which makes substituting it kinda pointless
