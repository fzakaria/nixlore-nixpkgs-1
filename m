From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdevil: fix compilation on Darwin with clang
Date: Mon, 06 May 2024 18:29:25 +0000
Message-ID: <309606.rc1591401050@nixpkgs.nixlore.dev>
In-Reply-To: <309606.patch.90df6a379205@nixpkgs.nixlore.dev>
References: <309606@nixpkgs.nixlore.dev> <309606.patch.90df6a379205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309606#discussion_r1591401050
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdevil/default.nix b/pkgs/development/libraries/libdevil/default.nix
> @@ -35,6 +35,8 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    configureFlags = [ "--enable-ILU" "--enable-ILUT" ];
>  
> +  CXXFLAGS = lib.optionalString stdenv.isDarwin "-Wno-register";

```suggestion
  CXXFLAGS = lib.optionalString stdenv.cc.isClang "-Wno-register";
```
for the initial error at least
