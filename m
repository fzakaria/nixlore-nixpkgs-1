From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] sfml: 2.5.1 -> 3.0.0
Date: Fri, 21 Mar 2025 17:57:04 +0000
Message-ID: <387764.rc2008065366@nixpkgs.nixlore.dev>
In-Reply-To: <387764.patch.6340e5d7ef39@nixpkgs.nixlore.dev>
References: <387764@nixpkgs.nixlore.dev> <387764.patch.6340e5d7ef39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387764#discussion_r2008065366
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qs/qstopmotion/package.nix b/pkgs/by-name/qs/qstopmotion/package.nix
> @@ -1,69 +1,73 @@
> [...]
>    src = fetchurl {
> -    url = "mirror://sourceforge/project/${pname}/Version_${
> -      builtins.replaceStrings [ "." ] [ "_" ] version
> -    }/${pname}-${version}-Source.tar.gz";
> -    sha256 = "sha256-jyBUyadkSuQKXOrr5XZ1jy6of1Qw8S2HPxuOrPc7RnE=";
> +    url = "mirror://sourceforge/project/${finalAttrs.pname}/Version_${
> +      builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version
> +    }/${finalAttrs.pname}-${finalAttrs.version}-Source.tar.gz";

```suggestion
    url = "mirror://sourceforge/project/qstopmotion/Version_${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}/qstopmotion-${finalAttrs.version}-Source.tar.gz";
```
