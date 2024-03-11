From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add patchAntBuildfilesHook and use (almost) treewide
Date: Mon, 11 Mar 2024 13:08:02 +0000
Message-ID: <294516.rc1519688337@nixpkgs.nixlore.dev>
In-Reply-To: <294516.patch.a168e67375cb@nixpkgs.nixlore.dev>
References: <294516@nixpkgs.nixlore.dev> <294516.patch.a168e67375cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294516#discussion_r1519688337
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/processing/default.nix b/pkgs/applications/graphics/processing/default.nix
> @@ -52,6 +52,11 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-SzQemZ6iZ9o89/doV8YMv7DmyPSDyckJl3oyxJyfrm0=";
>    };
> 
> +  postPatch = ''
> +    shopt -s globstar
> +    substituteInPlace **/build.xml --replace-quiet '<jar ' '<jar modificationtime="0" '

Use a subprocess so your shell config doesn't bleed into other steps.
```suggestion
    (
      shopt -s globstar
      substituteInPlace **/build.xml --replace-quiet '<jar ' '<jar modificationtime="0" '
    )
```
