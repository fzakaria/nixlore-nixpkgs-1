From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poptracker: add XDG desktop file and format with nixfmt-rfc-style
Date: Tue, 16 Jul 2024 19:06:59 +0000
Message-ID: <326697.rc1679938227@nixpkgs.nixlore.dev>
In-Reply-To: <326697.rc1676857168@nixpkgs.nixlore.dev>
References: <326697@nixpkgs.nixlore.dev> <326697.rc1676857168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326697#discussion_r1679938227
X-GitHub-Login: drupol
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

Yes, `pname` shouldn't be reused somewhere else actually. Please use a string literal.
```suggestion
    substituteInPlace src/poptracker.cpp --replace "@assets@" "$out/share/poptracker/"
```
