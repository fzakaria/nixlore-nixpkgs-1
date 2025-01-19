From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyp2mat: fix cross build
Date: Sun, 19 Jan 2025 11:26:28 +0000
Message-ID: <375019.rc1921531501@nixpkgs.nixlore.dev>
In-Reply-To: <375019.patch.290030cafc4c@nixpkgs.nixlore.dev>
References: <375019@nixpkgs.nixlore.dev> <375019.patch.290030cafc4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375019#discussion_r1921531501
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyp2mat/package.nix b/pkgs/by-name/hy/hyp2mat/package.nix
> @@ -25,20 +26,27 @@ stdenv.mkDerivation rec {
>      sha256 = "03ibk51swxfl7pfrhcrfiffdi4mnf8kla0g1xj1lsrvrjwapfx03";
>    };
>  
> +  postPatch = lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''

We should do this unconditional to notice breakages on updates
