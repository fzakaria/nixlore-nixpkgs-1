From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baidupcs-go: fix building on darwin
Date: Sun, 22 Jun 2025 09:10:51 +0000
Message-ID: <418737.rc2160273788@nixpkgs.nixlore.dev>
In-Reply-To: <418737.patch.e7cd636ac1fc@nixpkgs.nixlore.dev>
References: <418737@nixpkgs.nixlore.dev> <418737.patch.e7cd636ac1fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418737#discussion_r2160273788
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/baidupcs-go/package.nix b/pkgs/by-name/ba/baidupcs-go/package.nix
> @@ -32,7 +32,7 @@ buildGoModule rec {
>  
>    postInstall = ''
>      rm -f $out/bin/AndroidNDKBuild
> -    ln -s $out/bin/BaiduPCS-Go $out/bin/baidupcs-go
> +    ln -s $out/bin/BaiduPCS-Go $out/bin/baidupcs-go || true

The default of APFS is being case insensitive, so instead of eating every type error on every platform including Linux, we should only run this on Linux and exclude it from being run on Darwin.
