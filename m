From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: fix passthru.data-compressed
Date: Mon, 19 Aug 2024 16:14:26 +0000
Message-ID: <335670.rc1722042059@nixpkgs.nixlore.dev>
In-Reply-To: <335670.rc1721093254@nixpkgs.nixlore.dev>
References: <335670@nixpkgs.nixlore.dev> <335670.rc1721093254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335670#discussion_r1722042059
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitea/package.nix b/pkgs/by-name/gi/gitea/package.nix
> @@ -88,7 +88,7 @@ in buildGoModule rec {
>    '';
>  
>    passthru = {
> -    data-compressed = lib.warn "gitea.passthru.data-compressed is deprecated. Use \"compressDrvWeb gitea.data\"." (compressDrvWeb gitea.data);
> +    data-compressed = lib.warn "gitea.passthru.data-compressed is deprecated. Use \"compressDrvWeb gitea.data\"." (compressDrvWeb gitea.data {});

Thanks! I'll see what I can do to get that merged.
