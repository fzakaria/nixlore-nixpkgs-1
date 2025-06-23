From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baidupcs-go: fix building on darwin
Date: Mon, 23 Jun 2025 11:23:00 +0000
Message-ID: <418737.rc2161368739@nixpkgs.nixlore.dev>
In-Reply-To: <418737.rc2160273788@nixpkgs.nixlore.dev>
References: <418737@nixpkgs.nixlore.dev> <418737.rc2160273788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418737#discussion_r2161368739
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

I don't think it is a general supported thing to change the case sensitivity of APFS. It will probably brick a lot of things.

Also for ext4 and general on Linux things need to be case sensitive.

Right now we just hide any kind of error like if the lower case binary exists in a future update.
