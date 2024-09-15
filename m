From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] itstool: fix cross
Date: Sun, 15 Sep 2024 21:32:10 +0000
Message-ID: <341556.rc1760342427@nixpkgs.nixlore.dev>
In-Reply-To: <341556.patch.6ac6165f2775@nixpkgs.nixlore.dev>
References: <341556@nixpkgs.nixlore.dev> <341556.patch.6ac6165f2775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341556#discussion_r1760342427
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/it/itstool/package.nix b/pkgs/by-name/it/itstool/package.nix
> @@ -1,7 +1,10 @@
> [...]
> -, fetchurl
> -, python3
> +{
> +  stdenv,
> +  lib,
> +  fetchurl,
> +  buildPackages,
> +  python3,

```suggestion
  python3Packages,
```

`python3Packages` is spliced so use it instead
