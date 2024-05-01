From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typesense: add darwin support
Date: Wed, 01 May 2024 19:00:29 +0000
Message-ID: <308343.rc1586664709@nixpkgs.nixlore.dev>
In-Reply-To: <308343.patch.3a0b4dffecc0@nixpkgs.nixlore.dev>
References: <308343@nixpkgs.nixlore.dev> <308343.patch.3a0b4dffecc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308343#discussion_r1586664709
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/typesense/default.nix b/pkgs/servers/search/typesense/default.nix
> @@ -59,7 +59,7 @@ stdenv.mkDerivation {
>      #     This is where I stopped trying for now.
>      # XXX: retry once typesense has officially released their bazel based build.
>      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> -    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" ];
> +    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];

```suggestion
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
```
