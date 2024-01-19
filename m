From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lsix: Fix Font Issues
Date: Fri, 19 Jan 2024 00:20:00 +0000
Message-ID: <281392.rc1458124889@nixpkgs.nixlore.dev>
In-Reply-To: <281392.rc1454332635@nixpkgs.nixlore.dev>
References: <281392@nixpkgs.nixlore.dev> <281392.rc1454332635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281392#discussion_r1458124889
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/lsix/default.nix b/pkgs/tools/graphics/lsix/default.nix
> @@ -20,18 +20,21 @@ stdenvNoCC.mkDerivation rec {
>  
>      runHook postInstall
>    '';
> +  wrapperPath = lib.makeBinPath ([
> +    (imagemagick.override { ghostscriptSupport = true;})
> +  ]);

`postFixup` can be overridden as well, I'd rather not use bespoke patterns without a solid reason
