From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clightning: add postgresql support
Date: Fri, 04 Jul 2025 21:15:21 +0000
Message-ID: <422151.rc2186117534@nixpkgs.nixlore.dev>
In-Reply-To: <422151.patch.ef8ecbaf1362@nixpkgs.nixlore.dev>
References: <422151@nixpkgs.nixlore.dev> <422151.patch.ef8ecbaf1362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422151#discussion_r2186117534
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clightning/package.nix b/pkgs/by-name/cl/clightning/package.nix
> @@ -66,9 +68,8 @@ stdenv.mkDerivation rec {
>  
>    # this causes some python trouble on a darwin host so we skip this step.
>    # also we have to tell libwally-core to use sed instead of gsed.
> -  postPatch =
> -    if !stdenv.hostPlatform.isDarwin then
> -      ''
> +  postPatch = 
> +     if !stdenv.hostPlatform.isDarwin then ''

this reformat is not-needed, please revert
