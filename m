From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchdog: init at 5.16
Date: Tue, 29 Oct 2024 13:30:12 +0000
Message-ID: <351037.rc1820803984@nixpkgs.nixlore.dev>
In-Reply-To: <351037.rc1820241145@nixpkgs.nixlore.dev>
References: <351037@nixpkgs.nixlore.dev> <351037.rc1820241145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351037#discussion_r1820803984
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/watchdog/package.nix b/pkgs/by-name/wa/watchdog/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "5.16";
> +  pname = "watchdog";
> +  src = fetchzip {
> +    url = "mirror://sourceforge/watchdog/watchdog-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-ecXsnPvAhlRB8jiTgK+i1j6m/0idNqmzjSqi6UGCydE=";
> +  };
> +  makeFlags = [
> +    "CONFIG_FILENAME:=${placeholder "out"}/etc/watchdog.conf"

I thought it would be nice to provide an example config file (which works as in for many cases). Also, the build breaks when trying to install the config file outside the store, so this killed two birds with one stone.

You can specify an alternate config file with `-c`, which works well.

If merged, my next step will be to create a module (and hopefully some NixOS tests) to make things even easier.
