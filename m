From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] colord: add enableSystemd option
Date: Thu, 10 Oct 2024 15:20:35 +0000
Message-ID: <347743.rc1795665403@nixpkgs.nixlore.dev>
In-Reply-To: <347743.patch.70ed042b934a@nixpkgs.nixlore.dev>
References: <347743@nixpkgs.nixlore.dev> <347743.patch.70ed042b934a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347743#discussion_r1795665403
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/colord/default.nix b/pkgs/tools/misc/colord/default.nix
> @@ -60,6 +62,8 @@ stdenv.mkDerivation rec {
>      "-Dvapi=true"
>      "-Ddaemon=${lib.boolToString enableDaemon}"
>      "-Ddaemon_user=colord"
> +    (lib.mesonBool "systemd" enableSystemd)
> +    (lib.mesonBool "udev_rules" (lib.elem "udev" udev.meta.pkgConfigModules))

Ooh I don't like this
