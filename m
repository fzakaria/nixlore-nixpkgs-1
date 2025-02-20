From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] console-setup: init at 1.234
Date: Thu, 20 Feb 2025 10:34:30 +0000
Message-ID: <375929.rc1963305733@nixpkgs.nixlore.dev>
In-Reply-To: <375929.rc1941797916@nixpkgs.nixlore.dev>
References: <375929@nixpkgs.nixlore.dev> <375929.rc1941797916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375929#discussion_r1963305733
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unifont/package.nix b/pkgs/by-name/un/unifont/package.nix
> @@ -20,6 +20,11 @@ stdenv.mkDerivation rec {
>      hash = "sha256-AqP+EZlNPNrx1L1dK2tglzXmgj4BdkroO3BOAuwvZA0=";
>    };
>  
> +  bdf = fetchurl {
> +    url = "mirror://gnu/unifont/${pname}-${version}/${pname}-${version}.bdf.gz";

Yep. We don't want to use pname like this anymore because it does not interact nicely with finalAttrs
