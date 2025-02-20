From: "bubblepipe" <bubblepipe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] image2display: init at 1.1.6.0
Date: Thu, 20 Feb 2025 11:27:38 +0000
Message-ID: <382537.rc1963397019@nixpkgs.nixlore.dev>
In-Reply-To: <382537.rc1958836579@nixpkgs.nixlore.dev>
References: <382537@nixpkgs.nixlore.dev> <382537.rc1958836579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382537#discussion_r1963397019
X-GitHub-Login: bubblepipe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/image2display/package.nix b/pkgs/by-name/im/image2display/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  projectFile = "Image2Display/Image2Display/Image2Display.csproj";
> +
> +  postFixup = ''
> +    rm $out/bin/libAvaloniaNative.*
> +    rm $out/bin/libHarfBuzzSharp.*
> +    rm $out/bin/libSkiaSharp.*

Sure! 
```
  postFixup =
    lib.optionalString stdenv.isLinux ''
      rm $out/bin/libHarfBuzzSharp.so
      rm $out/bin/libSkiaSharp.so
    ''
    + lib.optionalString stdenv.isDarwin ''
      rm $out/bin/libAvaloniaNative.dylib
      rm $out/bin/libHarfBuzzSharp.dylib
      rm $out/bin/libSkiaSharp.dylib
    '';
```
This should be better
