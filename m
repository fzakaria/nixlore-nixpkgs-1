From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: 0-unstable-2025-06-18 -> 0-unstable-2025-06-27
Date: Sun, 29 Jun 2025 09:43:33 +0000
Message-ID: <420704.rc2173682852@nixpkgs.nixlore.dev>
In-Reply-To: <420704.patch.92574171b810@nixpkgs.nixlore.dev>
References: <420704@nixpkgs.nixlore.dev> <420704.patch.92574171b810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420704#discussion_r2173682852
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
> @@ -141,7 +141,7 @@ stdenv.mkDerivation (finalAttrs: {
>    # ld: [...]/OESVertexArrayObject.cpp.o: undefined reference to symbol 'glIsVertexArrayOES'
>    # ld: [...]/libGL.so.1: error adding symbols: DSO missing from command line
>    # https://github.com/LadybirdBrowser/ladybird/issues/371#issuecomment-2616415434
> -  env.NIX_LDFLAGS = "-lGL -lfontconfig";
> +  env.NIX_LDFLAGS = lib.optionalString (!stdenv.isDarwin) "-lGL -lfontconfig";

```suggestion
  env.NIX_LDFLAGS = lib.optionalString (!stdenv.hostPlatform.isDarwin) "-lGL -lfontconfig";
```
