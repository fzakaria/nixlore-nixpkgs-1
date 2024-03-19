From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-terminal-exec: unstable-2023-12-08 -> 0.9.0
Date: Tue, 19 Mar 2024 21:53:59 +0000
Message-ID: <297260.rc1531163670@nixpkgs.nixlore.dev>
In-Reply-To: <297260.patch.b1d1eaa36a05@nixpkgs.nixlore.dev>
References: <297260@nixpkgs.nixlore.dev> <297260.patch.b1d1eaa36a05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297260#discussion_r1531163670
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-terminal-exec/package.nix b/pkgs/by-name/xd/xdg-terminal-exec/package.nix
> @@ -21,6 +22,12 @@ stdenvNoCC.mkDerivation {
>      runHook postInstall
>    '';
>  
> +  dontPatchShebangs = true;
> +  postFixup = ''
> +    substituteInPlace $out/bin/xdg-terminal-exec \
> +      --replace-fail '#!/bin/sh' '#!${dash}/bin/dash'

```suggestion
      --replace-fail '#!/bin/sh' '#!${lib.getExe dash}'
```
