From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkg-config: Fix build with gcc-15
Date: Thu, 03 Jul 2025 14:32:24 +0000
Message-ID: <420107.rc2182950898@nixpkgs.nixlore.dev>
In-Reply-To: <420107.rc2168029726@nixpkgs.nixlore.dev>
References: <420107@nixpkgs.nixlore.dev> <420107.rc2168029726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420107#discussion_r2182950898
X-GitHub-Login: Ma27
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

@RossComputerGuy because this was brought up in #421115 again: I think saving rebuilds here is the wrong call.

There's zero rush to do it, but conditionals make this more complicated and I don't see why this would fail with gcc14.
