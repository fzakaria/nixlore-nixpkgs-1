From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsForQt5: use makeScopeWithSplicing
Date: Mon, 13 Nov 2023 22:45:50 +0000
Message-ID: <266537.rc1391783626@nixpkgs.nixlore.dev>
In-Reply-To: <266537.patch.d895c56c60c6@nixpkgs.nixlore.dev>
References: <266537@nixpkgs.nixlore.dev> <266537.patch.d895c56c60c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266537#discussion_r1391783626
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
> @@ -7,13 +7,19 @@
> [...]
> +, generateSplicesForMkScope
>  }:
>  
> -(lib.makeScope pkgs.newScope ( self:
> -
>  let
> +  pkgs = __splicedPackages;
> +  qt5 = __splicedPackages.qt5;

@amjoseph-nixpkgs 
this is the issue

```
nix-repl> pkgsCross.aarch64-multiplatform.pkgsBuildTarget.targetPackages.libsForQt5.qtbase ? __spliced
true
```


Fixing it..
