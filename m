From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc14: 14-20241116 -> 14.2.1.20250322
Date: Mon, 31 Mar 2025 15:08:56 +0000
Message-ID: <393857.rc2021236994@nixpkgs.nixlore.dev>
In-Reply-To: <393857.patch.7ee958a27041@nixpkgs.nixlore.dev>
References: <393857@nixpkgs.nixlore.dev> <393857.patch.7ee958a27041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393857#discussion_r2021236994
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
> @@ -74,6 +75,18 @@ let
> [...]
> +  # snapshots have a form like MAJOR.MINOR.MICRO.DATE, like 14.2.1.20250322
> +  isSnapshot = lib.length (lib.splitVersion version) == 4;
> +  # return snapshot date of gcc's given version:
> +  #   "14.2.1.20250322" -> "20250322"
> +  #   "14.2.0" -> ""
> +  snapDate = lib.concatStrings (lib.drop 3 (lib.splitVersion version));
> +  # return base version without a snapshot:
> +  #   "14.2.1.20250322" -> "14.2.0"

typo:
```suggestion
  #   "14.2.1.20250322" -> "14.2.1"
```
