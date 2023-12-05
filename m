From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/65] default-gcc-version: 12 -> 13 if !isDarwin && !isAarch64
Date: Tue, 05 Dec 2023 05:54:51 +0000
Message-ID: <268097.rc1414914419@nixpkgs.nixlore.dev>
In-Reply-To: <268097.rc1414892199@nixpkgs.nixlore.dev>
References: <268097@nixpkgs.nixlore.dev> <268097.rc1414892199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268097#discussion_r1414914419
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/default.nix b/pkgs/desktops/deepin/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, pkgs, config, libsForQt5 }:
> +{ lib, pkgs, config, stdenv, libsForQt5 }:

> Does this really work?

No, it doesn't.  I've dropped it.  The `deepin` packageset is a tight mutually-recursive ball and it's really hard to selectively override things in there.  I will let the `deepin` maintainers deal with it.
