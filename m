From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: mkDerivation rec {} -> mkDerivation (finalAttrs: {})
Date: Mon, 21 Apr 2025 15:28:54 +0000
Message-ID: <400544.rc2052602352@nixpkgs.nixlore.dev>
In-Reply-To: <400544.rc2052584753@nixpkgs.nixlore.dev>
References: <400544@nixpkgs.nixlore.dev> <400544.rc2052584753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400544#discussion_r2052602352
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/duckmarines/default.nix b/pkgs/games/duckmarines/default.nix
> @@ -19,16 +19,16 @@ stdenv.mkDerivation rec {
>  
>    desktopItem = makeDesktopItem {
>      name = "duckmarines";
> -    exec = pname;
> -    icon = icon;
> +    exec = finalAttrs.pname;

The field is called `exec` tho, not `pname` (I don't know much about `makeDesktopItem`)
