From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] at-spi2-core: add flag to disable systemd support
Date: Mon, 01 Jan 2024 17:02:43 +0000
Message-ID: <278097.rc1439059564@nixpkgs.nixlore.dev>
In-Reply-To: <278097.patch.cf0d81236ad0@nixpkgs.nixlore.dev>
References: <278097@nixpkgs.nixlore.dev> <278097.patch.cf0d81236ad0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278097#discussion_r1439059564
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/at-spi2-core/default.nix b/pkgs/development/libraries/at-spi2-core/default.nix
> @@ -71,9 +72,11 @@ stdenv.mkDerivation rec {
>      # including the entire dbus closure in libraries linked with
>      # the at-spi2-core libraries.
>      "-Ddbus_daemon=/run/current-system/sw/bin/dbus-daemon"
> -  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
> +  ] ++ lib.optionals systemdSupport [

dbus_broker is unavailable without systemd.
