From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/make-tarball.nix: avoid hardlinks
Date: Tue, 04 Jun 2024 10:56:16 +0000
Message-ID: <317122.rc1625796073@nixpkgs.nixlore.dev>
In-Reply-To: <317122.patch.72e89d74616d@nixpkgs.nixlore.dev>
References: <317122@nixpkgs.nixlore.dev> <317122.patch.72e89d74616d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317122#discussion_r1625796073
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/make-tarball.nix b/pkgs/top-level/make-tarball.nix
> @@ -55,6 +55,8 @@ pkgs.releaseTools.sourceTarball {
>      echo "file json-br $packages" >> $out/nix-support/hydra-build-products
>    '';
>  
> +  # --hard-dereference: reproducibility for src if auto-optimise-store = true
> +  #   Some context: https://github.com/NixOS/nix/issues/10395

```suggestion
  #   Some context: https://github.com/NixOS/infra/issues/438
```

That gives better context imo (https://github.com/NixOS/infra/issues/438)
