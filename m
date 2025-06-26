From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkg-config: Fix build with gcc-15
Date: Thu, 26 Jun 2025 03:34:47 +0000
Message-ID: <420107.rc2168029726@nixpkgs.nixlore.dev>
In-Reply-To: <420107.patch.d492542d92e6@nixpkgs.nixlore.dev>
References: <420107@nixpkgs.nixlore.dev> <420107.patch.d492542d92e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420107#discussion_r2168029726
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkg-config-unwrapped/package.nix b/pkgs/by-name/pk/pkg-config-unwrapped/package.nix
> @@ -26,7 +26,8 @@ stdenv.mkDerivation rec {
>    # http://bugs.freedesktop.org/show_bug.cgi?id=4738, migrated to
>    # https://gitlab.freedesktop.org/pkg-config/pkg-config/issues/28
>    patches =
> -    lib.optional (!vanilla) ./requires-private.patch
> +    [ ./gcc-15.patch ]

Since GCC is not the current version yet, let's do `stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.cc.version "15.0"`
