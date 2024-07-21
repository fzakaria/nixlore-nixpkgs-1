From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ldc: split includes to separate output
Date: Sun, 21 Jul 2024 00:07:50 +0000
Message-ID: <324400.rc1685554749@nixpkgs.nixlore.dev>
In-Reply-To: <324400.patch.2ac637b098b1@nixpkgs.nixlore.dev>
References: <324400@nixpkgs.nixlore.dev> <324400.patch.2ac637b098b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324400#discussion_r1685554749
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ldc/package.nix b/pkgs/by-name/ld/ldc/package.nix
> @@ -142,4 +148,34 @@ stdenv.mkDerivation (finalAttrs: {
>      maintainers = with maintainers; [ lionello jtbx ];
>      platforms = [ "x86_64-linux" "i686-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
>    };
> +
> +  passthru.tests = let

```suggestion
  passthru.tests = let
    ldc = finalAttrs.finalPackage;
```
