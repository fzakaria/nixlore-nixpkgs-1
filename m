From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: fix passthru.data-compressed
Date: Mon, 19 Aug 2024 00:02:32 +0000
Message-ID: <335670.rc1721093254@nixpkgs.nixlore.dev>
In-Reply-To: <335670.patch.1bd350449a98@nixpkgs.nixlore.dev>
References: <335670@nixpkgs.nixlore.dev> <335670.patch.1bd350449a98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335670#discussion_r1721093254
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

I think you can just remove this trace. It's fine to go through either door: you can call the function yourself, or you can rely on the gitea derivation to provide it.

It _is_ a shame that `buildGoModule` doesn't support `(finalAttrs:` style, which would let this actually use the fixpoint finalPackage.
