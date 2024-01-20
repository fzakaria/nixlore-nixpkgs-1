From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liba2i: init at 0.6
Date: Sat, 20 Jan 2024 22:03:55 +0000
Message-ID: <282329.rc1460675261@nixpkgs.nixlore.dev>
In-Reply-To: <282329.rc1460573112@nixpkgs.nixlore.dev>
References: <282329@nixpkgs.nixlore.dev> <282329.rc1460573112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282329#discussion_r1460675261
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liba2i/package.nix b/pkgs/by-name/li/liba2i/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +      --replace 'SHELL := /usr/bin/env' "" \
> +      --replace '.SHELLFLAGS := -S bash -Eeuo pipefail -c' ""
> +    substituteInPlace share/mk/build-deps.mk \
> +      --replace 'DEFAULT_CFLAGS += -Werror' ""
> +  '';
> +
> +  makeFlags = [
> +    "DESTDIR=${placeholder "out"}"

Fixed, thanks!
