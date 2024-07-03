From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome.gnome-remote-desktop: re-enable tests
Date: Wed, 03 Jul 2024 16:38:47 +0000
Message-ID: <324361.rc1664476592@nixpkgs.nixlore.dev>
In-Reply-To: <324361@nixpkgs.nixlore.dev>
References: <324361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324361#discussion_r1664476592
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gnome-remote-desktop/default.nix b/pkgs/desktops/gnome/core/gnome-remote-desktop/default.nix
> @@ -73,7 +85,6 @@ stdenv.mkDerivation rec {
>      "-Dsystemd_system_unit_dir=${placeholder "out"}/lib/systemd/system"
>      "-Dsystemd_sysusers_dir=${placeholder "out"}/lib/sysusers.d"
>      "-Dsystemd_tmpfiles_dir=${placeholder "out"}/lib/tmpfiles.d"
> -    "-Dtests=false" # Too deep of a rabbit hole.

This just re-enables building them. To actually run them, you need `doCheck = true`, which I tried in 1de0e97b3721f5361c738d13308123e02f563515 but did not manage to make it work after spending few hours on it so I left it with `doCheck = false`.

efb08d9060b804c4d8525c42be2b960a53354a0a reverted the work because it was left unfinished for such a long time that, not being used, it probably bit-rotted anyway.
