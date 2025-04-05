From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: fix and improve some `src`s
Date: Sat, 05 Apr 2025 21:30:14 +0000
Message-ID: <391262.rc2029974630@nixpkgs.nixlore.dev>
In-Reply-To: <391262.patch.4c9993c5a4ad@nixpkgs.nixlore.dev>
References: <391262@nixpkgs.nixlore.dev> <391262.patch.4c9993c5a4ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391262#discussion_r2029974630
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/m1/m17n_db/package.nix b/pkgs/by-name/m1/m17n_db/package.nix
> @@ -12,8 +12,8 @@ stdenv.mkDerivation rec {
>    version = "1.8.9";
>  
>    src = fetchurl {
> -    url = "https://download.savannah.gnu.org/releases/m17n/m17n-db-${version}.tar.gz";
> -    sha256 = "sha256-SBJUo4CqnGbX9Ow6o3Kn4dL+R/w53252BEvUQBfEJKQ=";
> +    url = "mirror://savannah/m17n/${pname}-${version}.tar.gz";

Tested with `nix-build -A m17n_db.src --check` ✅
