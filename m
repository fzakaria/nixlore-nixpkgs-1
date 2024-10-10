From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] colord: add enableSystemd option
Date: Thu, 10 Oct 2024 15:24:31 +0000
Message-ID: <347743.rc1795672311@nixpkgs.nixlore.dev>
In-Reply-To: <347743.rc1795665403@nixpkgs.nixlore.dev>
References: <347743@nixpkgs.nixlore.dev> <347743.rc1795665403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347743#discussion_r1795672311
X-GitHub-Login: alyssais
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

Not all udev implementations (libudev-zero) implement udev rules, just the library interface.  To indicate that, they don't provide udev.pc, which is a file that only tells you the udev rules directory.  In that case, udev_rules must be disabled, or the build will fail due to it not being able to tell where to install its rules due to lack of udev.pc.  You might think that we could override that using pkg-config environment variables, but unfortunately it only looks at those _after_ it's found the .pc files.
