From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/repart-image: refactor to use mkDerivation instead of runCommand
Date: Thu, 21 Mar 2024 10:23:19 +0000
Message-ID: <297224.rc1533600125@nixpkgs.nixlore.dev>
In-Reply-To: <297224.patch.d7ef2defdadd@nixpkgs.nixlore.dev>
References: <297224@nixpkgs.nixlore.dev> <297224.patch.d7ef2defdadd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297224#discussion_r1533600125
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart-image.nix b/nixos/modules/image/repart-image.nix
> @@ -78,53 +76,87 @@ let
> [...]
>      for f in ${imageFileBasename}*; do
>        echo "Compressing $f with ${compression.algorithm}..."
>        # Keep the original file when compressing and only delete it afterwards
>        ${compressionCommand} $f && rm $f
>      done
> -  fi
> -''
> +  '') + ''

```suggestion
  '' + ''
```
