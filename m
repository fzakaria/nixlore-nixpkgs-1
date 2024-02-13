From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: partially fix cross-compilation
Date: Tue, 13 Feb 2024 10:11:39 +0000
Message-ID: <288465.rc1487540987@nixpkgs.nixlore.dev>
In-Reply-To: <288465.patch.f54875f90e7e@nixpkgs.nixlore.dev>
References: <288465@nixpkgs.nixlore.dev> <288465.patch.f54875f90e7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288465#discussion_r1487540987
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/oildev.nix b/pkgs/development/misc/resholve/oildev.nix
> @@ -103,7 +85,7 @@ rec {
>        "--without-readline"
>      ];
>  
> -    nativeBuildInputs = [ re2c file makeWrapper ];
> +    nativeBuildInputs = [ pkgsBuildBuild.re2c file makeWrapper ];

```suggestion
    depsBuildBuild = [ re2c ];
    nativeBuildInputs = [ file makeWrapper ];
```
