From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lsix: Fix Font Issues
Date: Wed, 17 Jan 2024 01:48:11 +0000
Message-ID: <281392.rc1454332635@nixpkgs.nixlore.dev>
In-Reply-To: <281392.patch.7de26cd22225@nixpkgs.nixlore.dev>
References: <281392@nixpkgs.nixlore.dev> <281392.patch.7de26cd22225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281392#discussion_r1454332635
X-GitHub-Login: fpletz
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

This doesn't need to be an a parameter for `mkDerivation`, right? Either just `let` this in `postFixup` or interpolate the `makeBinPath` call directly into the string as before.
