From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 22:41:12 +0000
Message-ID: <346043.rc1786913713@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786276679@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786276679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786913713
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13940,6 +13940,10 @@ with pkgs;
>      zig = buildPackages.zig_0_12;
>    };
>  
> +  # A minimal xar is needed to break an infinite recursion between macfuse-stubs and xar.
> +  # It is also needed to reduce the amount of unnecessary stuff in the Darwin bootstrap.
> +  xarMinimal = callPackage ../by-name/xa/xar/package.nix { e2fsprogs = null; };

bzip2 and xz are already in the Darwin bootstrap. My goal is not to pull e2fsprogs and (eventually) macfuse-stubs into the Darwin bootstrap. I don’t want to risk ld64 doing something weird in the future if it doesn’t have bzip2 or xz support in its libxar.

> By the way, the infinite recursion doesn’t currently exist, right? It might be best to avoid putting speculative explanation in here that will only be true when a reverted PR has been adapted and merged again.

Will the comment be updated when that PR is merged again?
