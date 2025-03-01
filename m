From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_dbus:_1.14.10_=E2=86=92_1.16.2?=
Date: Sat, 01 Mar 2025 19:05:28 +0000
Message-ID: <386170.rc1976475453@nixpkgs.nixlore.dev>
In-Reply-To: <386170@nixpkgs.nixlore.dev>
References: <386170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386170#discussion_r1976475453
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
> @@ -81,52 +82,54 @@ stdenv.mkDerivation rec {
> [...]
> -      "--with-systemduserunitdir=${placeholder "out"}/etc/systemd/user"
> -    ]
> -    ++ lib.optional (!x11Support) "--without-x"
> -    ++ lib.optionals stdenv.hostPlatform.isLinux [
> -      "--enable-apparmor"
> -      "--enable-libaudit"
> -    ]
> -    ++ lib.optionals enableSystemd [ "SYSTEMCTL=${systemdMinimal}/bin/systemctl" ];

`user/dbus.socket` uses FHS path.
