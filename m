From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig.hook: support zig 0.12; ncdu: 2.3 -> 2.4, bump zig to 0.12
Date: Sat, 27 Apr 2024 16:26:59 +0000
Message-ID: <307243.rc1581855030@nixpkgs.nixlore.dev>
In-Reply-To: <307243.rc1581848929@nixpkgs.nixlore.dev>
References: <307243@nixpkgs.nixlore.dev> <307243.rc1581848929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307243#discussion_r1581855030
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ncdu/default.nix b/pkgs/tools/misc/ncdu/default.nix
> @@ -2,23 +2,23 @@
>  , stdenv
>  , fetchurl
>  , ncurses
> -, zig_0_11
> +, zig_0_12

Oh hell!

Time for another treewide fixup...

P.S.:

Explaining a bit:

In the foreseeable future all the packages will be migrated to by-name hierarchy.

Pinning inputs inside expressions this way complicates the override interface, as explained in the by-name manual:

https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults
