From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc14: 14-20241116 -> 14.2.1.20250322
Date: Thu, 27 Mar 2025 23:56:41 +0000
Message-ID: <393857.rc2017735507@nixpkgs.nixlore.dev>
In-Reply-To: <393857.patch.7ee958a27041@nixpkgs.nixlore.dev>
References: <393857@nixpkgs.nixlore.dev> <393857.patch.7ee958a27041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393857#discussion_r2017735507
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
> @@ -74,6 +75,18 @@ let
> [...]
> +  # return snapshot date of gcc's given version:
> +  #   "14.2.1.20250322" -> "20250322"
> +  #   "14.2.0" -> ""
> +  snapDate = lib.concatStrings (lib.drop 3 (lib.splitVersion version));
> +  # return base version without a snapshot:
> +  #   "14.2.1.20250322" -> "14.2.0"
> +  #   "14.2.0" -> "14.2.0"
> +  baseVersion = lib.concatStringsSep "." (lib.take 3 (lib.splitVersion version));

Does upstream ever use the three‐dots convention here? Maybe `14.2.1-20250322` would be closer to the `14-20250322` naming of the tarballs and a little easier to parse?
