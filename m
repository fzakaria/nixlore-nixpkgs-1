From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baidupcs-go: fix building on darwin
Date: Sun, 22 Jun 2025 09:13:44 +0000
Message-ID: <418737.rc2160274429@nixpkgs.nixlore.dev>
In-Reply-To: <418737.rc2160273788@nixpkgs.nixlore.dev>
References: <418737@nixpkgs.nixlore.dev> <418737.rc2160273788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418737#discussion_r2160274429
X-GitHub-Login: Aleksanaa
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

But APFS can still be case sensitive and ext4 and f2fs may not be case sensitive
