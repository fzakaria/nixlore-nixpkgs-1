From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshBootstrapTools: remove overlay, prune tools, use tar.xz archive
Date: Sun, 17 Mar 2024 12:13:04 +0000
Message-ID: <295557.rc1527490164@nixpkgs.nixlore.dev>
In-Reply-To: <295557.patch.3cdd8d05f0fc@nixpkgs.nixlore.dev>
References: <295557@nixpkgs.nixlore.dev> <295557.patch.3cdd8d05f0fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295557#discussion_r1527490164
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -29,188 +13,243 @@ let cross = if crossSystem != null
> [...]
>  
>        # copy sigtool
> -      cp -d ${pkgs.darwin.sigtool}/bin/sigtool $out/bin
> -      cp -d ${pkgs.darwin.sigtool}/bin/codesign $out/bin
> +      cp -d ${getBin pkgs.darwin.sigtool}/bin/sigtool $out/bin
> +      cp -d ${getBin pkgs.darwin.sigtool}/bin/codesign $out/bin
>  
> -      cp -d ${lib.getLib darwin.ICU}/lib/libicu*.dylib $out/lib

Dropping ICU is intentional right? Do believe it's fine because we're dropping it from the source releases altogether.
