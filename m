From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wehat-uos: link license to prevent being garbage collected
Date: Tue, 23 Apr 2024 03:16:49 +0000
Message-ID: <305929.rc1575589283@nixpkgs.nixlore.dev>
In-Reply-To: <305929.patch.bfd8b1787961@nixpkgs.nixlore.dev>
References: <305929@nixpkgs.nixlore.dev> <305929.patch.bfd8b1787961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305929#discussion_r1575589283
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wechat-uos/package.nix b/pkgs/by-name/we/wechat-uos/package.nix
> @@ -87,6 +83,27 @@ let
> [...]
> +    installPhase = ''
> +      runHook preInstall
> +
> +      mkdir -p $out
> +      cp -r * $out/
> +
> +      runHook postInstall
> +    '';

```suggestion
    '';
    outputHashAlgo = "sha256";
    outputHashMode = "recursive";
    outputHash = "sha256-pNftwtUZqBsKBSPQsEWlYLlb6h2Xd9j56ZRMi8I82ME=";
```

According to https://github.com/NixOS/nixpkgs/pull/305929#issuecomment-2071325401, it will be better to provide fixed output hash to actually keep `license.tar.gz` from being garbage collected.
