From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lirc: fix cross-compilation
Date: Mon, 25 Dec 2023 19:32:23 +0000
Message-ID: <276622.rc1436144312@nixpkgs.nixlore.dev>
In-Reply-To: <276622.patch.618d7fcf2a43@nixpkgs.nixlore.dev>
References: <276622@nixpkgs.nixlore.dev> <276622.patch.618d7fcf2a43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276622#discussion_r1436144312
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lirc/default.nix b/pkgs/development/libraries/lirc/default.nix
> @@ -62,6 +62,10 @@ stdenv.mkDerivation rec {
>    preConfigure = ''
>      # use empty inc file instead of a from linux kernel generated one
>      touch lib/lirc/input_map.inc
> +
> +    # The PKG_CONFIG= option doesn't work, and neither does the environment variable.
> +    substituteInPlace ./configure \

could you please set PKGCONFIG instead patching configure, similiar to https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/talloc/default.nix#L43

This pattern is more common than patching.
