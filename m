From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] itstool: fix cross
Date: Sun, 15 Sep 2024 22:15:06 +0000
Message-ID: <341556.rc1760359973@nixpkgs.nixlore.dev>
In-Reply-To: <341556.patch.6ac6165f2775@nixpkgs.nixlore.dev>
References: <341556@nixpkgs.nixlore.dev> <341556.patch.6ac6165f2775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341556#discussion_r1760359973
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/it/itstool/package.nix b/pkgs/by-name/it/itstool/package.nix
> @@ -16,23 +19,22 @@ stdenv.mkDerivation rec {
> [...]
> -    python3.pkgs.wrapPython
> -  ];
> -
> -  buildInputs = [
> -    python3
> -    python3.pkgs.libxml2
> +    buildPackages.python3
> +    buildPackages.python3Packages.libxml2

```suggestion
    python3Packages.python
    python3Packages.libxml2
```
