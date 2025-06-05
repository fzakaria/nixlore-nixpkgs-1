From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/man-db: build cache per package
Date: Thu, 05 Jun 2025 22:09:02 +0000
Message-ID: <414076.rc2130616662@nixpkgs.nixlore.dev>
In-Reply-To: <414076.patch.5a60010f3893@nixpkgs.nixlore.dev>
References: <414076@nixpkgs.nixlore.dev> <414076.patch.5a60010f3893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414076#discussion_r2130616662
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/man-db.nix b/nixos/modules/misc/man-db.nix
> @@ -69,14 +69,76 @@ in
> [...]
> +            '';
> +
> +        paths = lib.pipe config.environment.systemPackages [
> +          (lib.subtractLists cfg.skipPackages)
> +
> +          # reverse sort on priority so that man pages from higher priority packages are processed last
> +          lib.sortProperties
> +          lib.reverseList

This doesn't appear to work.
