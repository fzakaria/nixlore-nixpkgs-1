From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atf: fix cross build
Date: Wed, 04 Jun 2025 22:58:24 +0000
Message-ID: <414036.rc2127567981@nixpkgs.nixlore.dev>
In-Reply-To: <414036.patch.fd6bfb9f14eb@nixpkgs.nixlore.dev>
References: <414036@nixpkgs.nixlore.dev> <414036.patch.fd6bfb9f14eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414036#discussion_r2127567981
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atf/package.nix b/pkgs/by-name/at/atf/package.nix
> @@ -47,6 +47,12 @@ stdenv.mkDerivation (finalAttrs: {
>      "CXXFLAGS=-std=c++14"
>    ];
>  
> +  configureFlags = lib.optionals stdenv.hostPlatform.isStatic [

This issue appears to fix non-static cross-compilation as well. Might also want to include a comment explaining why these are needed for cross-compilation.

```suggestion
  configureFlags = lib.optionals (!lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform) [
```
