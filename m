From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace pname with string literal
Date: Wed, 18 Jun 2025 00:08:42 +0000
Message-ID: <416998.rc2153366359@nixpkgs.nixlore.dev>
In-Reply-To: <416998.patch.1750d6c2feac@nixpkgs.nixlore.dev>
References: <416998@nixpkgs.nixlore.dev> <416998.patch.1750d6c2feac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416998#discussion_r2153366359
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bp/bpp-seq/package.nix b/pkgs/by-name/bp/bpp-seq/package.nix
> @@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
>    buildInputs = [ bpp-core ];
>  
>    postFixup = ''
> -    substituteInPlace $out/lib/cmake/${pname}/${pname}-targets.cmake  \
> +    substituteInPlace $out/lib/cmake/bpp-seq/bpp-seq-targets.cmake  \

praise:

This value is hardcoded in upstream https://github.com/BioPP/bpp-seq/blob/v2.4.1/CMakeLists.txt#L9

And it will be changed in next v3 https://github.com/BioPP/bpp-seq/commit/eb358946fbcf54675b03cc66962725785c364ddc#diff-1e7de1ae2d059d21e1dd75d5812d5a34b0222cef273b7c3a2af62eb747f9d20aR9

So, dropping the pname from this line sounds good to me :+1:
