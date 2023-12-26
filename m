From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lirc: fix cross-compilation
Date: Tue, 26 Dec 2023 05:01:51 +0000
Message-ID: <276622.rc1436240582@nixpkgs.nixlore.dev>
In-Reply-To: <276622.rc1436144312@nixpkgs.nixlore.dev>
References: <276622@nixpkgs.nixlore.dev> <276622.rc1436144312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276622#discussion_r1436240582
X-GitHub-Login: vs49688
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

Done, that's a much better workaround.
