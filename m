From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: fix broken debug mode and dependency build type overriding
Date: Sun, 28 Apr 2024 21:58:53 +0000
Message-ID: <299364.rc1582404474@nixpkgs.nixlore.dev>
In-Reply-To: <299364.patch.248b98ab3c5a@nixpkgs.nixlore.dev>
References: <299364@nixpkgs.nixlore.dev> <299364.patch.248b98ab3c5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299364#discussion_r1582404474
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
> @@ -26,10 +27,17 @@ stdenv.mkDerivation (args // {
>      (lib.warnIf (args ? qtInputs) "qt6.qtModule's qtInputs argument is deprecated" args.qtInputs or []) ++
>      (args.propagatedBuildInputs or []);
>  
> +  env.NIX_CFLAGS_COMPILE = let
> +    prev = if args ? env && args.env ? NIX_CFLAGS_COMPILE then "${args.env.NIX_CFLAGS_COMPILE} " else "";
> +  in "${prev}${if debug then "" else "-DQT_NO_DEBUG"}";

```suggestion
    prev = lib.optionalString (args ? env && args.env ? NIX_CFLAGS_COMPILE) "${args.env.NIX_CFLAGS_COMPILE} ";
  in "${prev}${lib.optonalString (!debug) "-DQT_NO_DEBUG"}";
```
