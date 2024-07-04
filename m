From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 1.45.4 -> 1.46.1
Date: Thu, 04 Jul 2024 13:13:42 +0000
Message-ID: <321644.rc1665697549@nixpkgs.nixlore.dev>
In-Reply-To: <321644.patch.cba1e458a849@nixpkgs.nixlore.dev>
References: <321644@nixpkgs.nixlore.dev> <321644.patch.cba1e458a849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321644#discussion_r1665697549
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> @@ -60,18 +60,12 @@ stdenv.mkDerivation rec {
> [...]
> -    # Allow for go.d plugins to access the right directory.
> -    # Can be removed once > v1.45.4 is released
> -    # https://github.com/netdata/netdata/pull/17661
> -    (fetchpatch {
> -      url = "https://patch-diff.githubusercontent.com/raw/netdata/netdata/pull/17661.patch";
> -      sha256 = "sha256-j+mrwkibQio2KO8UnV7sxzCoHmkcsalHNzP+YvrRz74=";
> -    })
> +    ./patches/dashboard-v2-removal.patch

We don't place patches in a subdirectory unless there are many.

```suggestion
    ./dashboard-v2-removal.patch
```
