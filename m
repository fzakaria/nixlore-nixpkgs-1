From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovftool: use correct version of xercesc
Date: Thu, 24 Apr 2025 23:55:27 +0000
Message-ID: <401057.rc2059384668@nixpkgs.nixlore.dev>
In-Reply-To: <401057.rc2059338801@nixpkgs.nixlore.dev>
References: <401057@nixpkgs.nixlore.dev> <401057.rc2059338801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401057#discussion_r2059384668
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/ovftool/package.nix b/pkgs/by-name/ov/ovftool/package.nix
> @@ -85,6 +85,15 @@ let
>    };
>  
>    ovftoolSystem = ovftoolSystems.${stdenv.system} or (throw "unsupported system ${stdenv.system}");
> +
> +  # Regrettably, we need to compile this version or else ovftool complains about unknown symbols.
> +  ovftool-xercesc = xercesc.overrideAttrs (prev: rec {

... yep. The xerces-c symbols have versions in them.
