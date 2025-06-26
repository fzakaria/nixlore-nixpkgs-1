From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkg-config: Fix build with gcc-15
Date: Thu, 26 Jun 2025 03:44:45 +0000
Message-ID: <420107.rc2168038476@nixpkgs.nixlore.dev>
In-Reply-To: <420107.rc2168029726@nixpkgs.nixlore.dev>
References: <420107@nixpkgs.nixlore.dev> <420107.rc2168029726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420107#discussion_r2168038476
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

That's not the point, it is that currently this would cause a world rebuild. By adding an optional with the condition I mentioned, we wouldn't have to push this to staging.
