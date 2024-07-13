From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poptracker: add XDG desktop file and format with nixfmt-rfc-style
Date: Sat, 13 Jul 2024 16:48:56 +0000
Message-ID: <326697.rc1676857168@nixpkgs.nixlore.dev>
In-Reply-To: <326697.patch.b3da0a15ad63@nixpkgs.nixlore.dev>
References: <326697@nixpkgs.nixlore.dev> <326697.patch.b3da0a15ad63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326697#discussion_r1676857168
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poptracker/package.nix b/pkgs/by-name/po/poptracker/package.nix
> @@ -26,14 +29,15 @@ stdenv.mkDerivation (finalAttrs: {
>    patches = [ ./assets-path.diff ];
>  
>    postPatch = ''
> -     substituteInPlace src/poptracker.cpp --replace "@assets@" "$out/share/$pname/"
> +    substituteInPlace src/poptracker.cpp --replace "@assets@" "$out/share/$pname/"

We should be consistent, either `${finalAttrs.pname}` or `$pname` or string literal.
I don't see much benefit from using `finalAttrs` here personally, I'd rather just use the literal...
