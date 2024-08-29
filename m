From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix lints `Arg to lib.optional is a list` `*Flags not a list`
Date: Thu, 29 Aug 2024 18:13:19 +0000
Message-ID: <337743.rc1736866780@nixpkgs.nixlore.dev>
In-Reply-To: <337743.rc1734944824@nixpkgs.nixlore.dev>
References: <337743@nixpkgs.nixlore.dev> <337743.rc1734944824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337743#discussion_r1736866780
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smuxi/package.nix b/pkgs/by-name/sm/smuxi/package.nix
> @@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
>    configureFlags = [
>      "--disable-frontend-gnome"
>      "--enable-frontend-stfl"
> -  ] ++ lib.optional guiSupport "--enable-frontend-gnome";
> +  ] ++ lib.optionals guiSupport [ "--enable-frontend-gnome" ];

Removed change, there was a another lint in this file, but instead I did this accidentally.
