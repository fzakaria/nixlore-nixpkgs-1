From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensubdiv: add Metal support
Date: Fri, 16 Feb 2024 09:29:23 +0000
Message-ID: <286053.rc1492190159@nixpkgs.nixlore.dev>
In-Reply-To: <286053.patch.c174d176f001@nixpkgs.nixlore.dev>
References: <286053@nixpkgs.nixlore.dev> <286053.patch.c174d176f001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286053#discussion_r1492190159
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opensubdiv/default.nix b/pkgs/development/libraries/opensubdiv/default.nix
> @@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
>        xorg.libXinerama xorg.libXi
>      ]
>      ++ lib.optional (openclSupport && !stdenv.isDarwin) ocl-icd

```suggestion
    ++ lib.optionals (openclSupport && !stdenv.isDarwin) [ ocl-icd ]
```
