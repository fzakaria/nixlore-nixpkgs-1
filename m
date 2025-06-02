From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Mon, 02 Jun 2025 19:02:16 +0000
Message-ID: <361571.rc2121943070@nixpkgs.nixlore.dev>
In-Reply-To: <361571.rc2120736099@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.rc2120736099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r2121943070
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pihole/package.nix b/pkgs/by-name/pi/pihole/package.nix
> @@ -0,0 +1,259 @@
> [...]
> +  sqlite,
> +  systemd,
> +  util-linux,
> +  stateDir ? "/etc/pihole",
> +  ...
> +}:
> +
> +(resholve.mkDerivation rec {

Resholve is a utility which replaces commands in scripts with absolute paths to those, which helps catch impurity and nonobvious dependencies.

It was made by a reviewer of the previous PR, who suggested incorporating it in this package.

I've removed the `rec`, turns out it's no longer necessary.
