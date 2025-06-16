From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace pname with string literal
Date: Mon, 16 Jun 2025 04:46:18 +0000
Message-ID: <416998.rc2149034674@nixpkgs.nixlore.dev>
In-Reply-To: <416998.patch.1750d6c2feac@nixpkgs.nixlore.dev>
References: <416998@nixpkgs.nixlore.dev> <416998.patch.1750d6c2feac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416998#discussion_r2149034674
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whitesur-gtk-theme/package.nix b/pkgs/by-name/wh/whitesur-gtk-theme/package.nix
> @@ -28,17 +28,18 @@ let
>    single = x: lib.optional (x != null) x;
>  
>  in
> -lib.checkListOfEnum "${pname}: window control buttons variants" [ "normal" "alt" "all" ] altVariants
> +lib.checkListOfEnum "whitesur-gtk-theme: window control buttons variants" [ "normal" "alt" "all" ]

Is `pname` unsuitable for `checkListOfEnum`? Using `pname` seems reasonable for that purpose. Even if the repository name differs, displaying `pname` is still useful.
