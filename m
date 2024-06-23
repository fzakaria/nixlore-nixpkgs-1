From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: darwin support, add maintainer
Date: Sun, 23 Jun 2024 15:08:28 +0000
Message-ID: <320122.rc1650096412@nixpkgs.nixlore.dev>
In-Reply-To: <320122.patch.bfc5feda992e@nixpkgs.nixlore.dev>
References: <320122@nixpkgs.nixlore.dev> <320122.patch.bfc5feda992e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320122#discussion_r1650096412
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcsx2/package.nix b/pkgs/by-name/pc/pcsx2/package.nix
> @@ -144,9 +16,23 @@ llvmPackages_17.stdenv.mkDerivation (finalAttrs: {
> [...]
> +      matteopacini
> +    ];
>      mainProgram = "pcsx2-qt";
> -    platforms = [ "x86_64-linux" ];
> +    platforms = [ "x86_64-linux" ] ++ platforms.darwin;
> +    sourceProvenance =
> +      lib.optional stdenv.isDarwin sourceTypes.binaryNativeCode
> +      ++ lib.optional stdenv.isLinux sourceTypes.fromSource;

Nice! 👍 

My first thought was to overwrite add `sourceProvenance` in the platforms specific package files, e.g. for `darwin.nix`:
```
meta = meta // {
  sourceProvenance = lib.sourceTypes.binaryNativeCode;
};
```

Not sure if there is any benefit to that, but thought I'd share…
