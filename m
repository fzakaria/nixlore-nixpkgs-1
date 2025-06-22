From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baidupcs-go: fix building on darwin
Date: Sun, 22 Jun 2025 09:16:48 +0000
Message-ID: <418737.rc2160275065@nixpkgs.nixlore.dev>
In-Reply-To: <418737.rc2160273788@nixpkgs.nixlore.dev>
References: <418737@nixpkgs.nixlore.dev> <418737.rc2160273788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418737#discussion_r2160275065
X-GitHub-Login: Prince213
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

Nix store is case sensitive but the filesystem for $out may not so we have to do this.
