From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: fix and improve some `src`s
Date: Sat, 05 Apr 2025 21:26:23 +0000
Message-ID: <391262.rc2029973904@nixpkgs.nixlore.dev>
In-Reply-To: <391262.patch.4c9993c5a4ad@nixpkgs.nixlore.dev>
References: <391262@nixpkgs.nixlore.dev> <391262.patch.4c9993c5a4ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391262#discussion_r2029973904
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/devilspie2/default.nix b/pkgs/applications/misc/devilspie2/default.nix
> @@ -15,8 +15,8 @@ stdenv.mkDerivation rec {
>    version = "0.44";
>  
>    src = fetchurl {
> -    url = "https://download.savannah.gnu.org/releases/devilspie2/devilspie2-${version}.tar.xz";
> -    sha256 = "Cp8erdKyKjGBY+QYAGXUlSIboaQ60gIepoZs0RgEJkA=";
> +    url = "mirror://savannah/${pname}/${pname}-${version}.tar.xz";

Tested with `nix-build -A devilspie2.src --check` ✅
