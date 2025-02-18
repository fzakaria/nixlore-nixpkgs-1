From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] image2display: init at 1.1.6.0
Date: Tue, 18 Feb 2025 04:33:56 +0000
Message-ID: <382537.rc1959044222@nixpkgs.nixlore.dev>
In-Reply-To: <382537.rc1958836579@nixpkgs.nixlore.dev>
References: <382537@nixpkgs.nixlore.dev> <382537.rc1958836579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382537#discussion_r1959044222
X-GitHub-Login: ghost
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

On nix darwin there is an additional `libAvaloniaNative.dylib`, compared with linux systems. 🤔
Should be fixed by using `rm -f`
