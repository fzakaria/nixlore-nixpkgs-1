From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacspeak: 58.0 -> 59.0
Date: Wed, 28 Feb 2024 12:42:26 +0000
Message-ID: <291953.rc1505903232@nixpkgs.nixlore.dev>
In-Reply-To: <291953.rc1505579705@nixpkgs.nixlore.dev>
References: <291953@nixpkgs.nixlore.dev> <291953.rc1505579705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291953#discussion_r1505903232
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emacspeak/package.nix b/pkgs/by-name/em/emacspeak/package.nix
> @@ -1,34 +1,38 @@
> [...]
> +, stdenv
>  , tcl
>  , tclx
> -, espeak-ng
>  }:
>  
> -stdenv.mkDerivation rec {
> +assert lib.versionAtLeast emacs.version "29";

I don't believe it is appropriate for the case here.

The [upstream NEWS](https://github.com/tvraman/emacspeak/blob/59.0/etc/NEWS) say Emacs 29.1 is required.
This is a different thing from saying "it has a bug that hinders it from running on older Emacsen".

Yes, on the end it implies that it will not be built on Emacs 28, but the semantics is different.
