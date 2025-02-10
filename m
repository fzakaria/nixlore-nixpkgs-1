From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: Replace testTarget with testTargets
Date: Mon, 10 Feb 2025 22:01:40 +0000
Message-ID: <306283.rc1949960551@nixpkgs.nixlore.dev>
In-Reply-To: <306283.patch.9f22e12deadf@nixpkgs.nixlore.dev>
References: <306283@nixpkgs.nixlore.dev> <306283.patch.9f22e12deadf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306283#discussion_r1949960551
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -408,6 +410,10 @@ let
>        exec "$@"
>      '';
>  
> +  testTargetsString =
> +    lib.warnIf (testTarget != "") "haskell-modules/generic-builder.testTarget is deprecated. Use testTargets instead"

```suggestion
    lib.warnIf (testTarget != "") "haskellPackages.mkDerivation: testTarget is deprecated. Use testTargets instead"
```
