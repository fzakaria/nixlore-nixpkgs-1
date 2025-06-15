From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atf: fix cross build
Date: Sun, 15 Jun 2025 00:52:08 +0000
Message-ID: <414036.rc2147387646@nixpkgs.nixlore.dev>
In-Reply-To: <414036.patch.fd6bfb9f14eb@nixpkgs.nixlore.dev>
References: <414036@nixpkgs.nixlore.dev> <414036.patch.fd6bfb9f14eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414036#discussion_r2147387646
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atf/package.nix b/pkgs/by-name/at/atf/package.nix
> @@ -47,6 +47,14 @@ stdenv.mkDerivation (finalAttrs: {
>      "CXXFLAGS=-std=c++14"
>    ];
>  
> +  # Needed for cross compilation to avoid check errors
> +  # https://github.com/NixOS/nixpkgs/issues/413910
> +  configureFlags = lib.optionals (!lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform) [

```suggestion
  configureFlags = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
```
