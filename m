From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] image2display: init at 1.1.6.0
Date: Wed, 19 Feb 2025 16:17:21 +0000
Message-ID: <382537.rc1961985957@nixpkgs.nixlore.dev>
In-Reply-To: <382537.rc1958836579@nixpkgs.nixlore.dev>
References: <382537@nixpkgs.nixlore.dev> <382537.rc1958836579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382537#discussion_r1961985957
X-GitHub-Login: SuperSandro2000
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

Not a fan of this as we could accumulate dead code through this. How about we make it conditional based on darwin?
