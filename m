From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: fix and improve some `src`s
Date: Sat, 05 Apr 2025 21:32:58 +0000
Message-ID: <391262.rc2029975141@nixpkgs.nixlore.dev>
In-Reply-To: <391262.patch.4c9993c5a4ad@nixpkgs.nixlore.dev>
References: <391262@nixpkgs.nixlore.dev> <391262.patch.4c9993c5a4ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391262#discussion_r2029975141
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xl/xlog/package.nix b/pkgs/by-name/xl/xlog/package.nix
> @@ -12,8 +12,8 @@ stdenv.mkDerivation rec {
>    version = "2.0.25";
>  
>    src = fetchurl {
> -    url = "https://download.savannah.gnu.org/releases/xlog/${pname}-${version}.tar.gz";
> -    sha256 = "sha256-NYC3LgoLXnJQURcZTc2xHOzOleotrWtOETMBgadf2qU=";
> +    url = "mirror://savannah/${pname}/${pname}-${version}.tar.gz";

Tested with `nix-build -A xlog.src --check` ✅
