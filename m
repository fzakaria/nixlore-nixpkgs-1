From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.modemmanager: fix build
Date: Wed, 08 May 2024 09:53:50 +0000
Message-ID: <310043.rc1593762594@nixpkgs.nixlore.dev>
In-Reply-To: <310043.patch.70f8ca6b42e3@nixpkgs.nixlore.dev>
References: <310043@nixpkgs.nixlore.dev> <310043.patch.70f8ca6b42e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310043#discussion_r1593762594
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/modemmanager/default.nix b/pkgs/tools/networking/modemmanager/default.nix
> @@ -45,26 +49,30 @@ stdenv.mkDerivation rec {
> [...]
> -    systemd
>      bash-completion
>      dbus
>      bash # shebangs in share/ModemManager/fcc-unlock.available.d/
> +  ] ++ lib.optionals withPolkit [
> +    polkit
> +  ] ++ lib.optionals withSystemd [
> +    systemd

Weird that we do not have qrtr dependency.

https://gitlab.freedesktop.org/mobile-broadband/ModemManager/-/blob/daa829287894273879799a383ed4dc373c6111b0/meson.build#L277

Apparently, it is propagated from libqmi.
