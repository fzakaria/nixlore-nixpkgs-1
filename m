From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pcsclite, pcsc{-d,tools}: fix cross, {systemd,udev,dbus}Support flags
Date: Fri, 19 Apr 2024 15:34:23 +0000
Message-ID: <305260.rc1572555916@nixpkgs.nixlore.dev>
In-Reply-To: <305260.rc1572440104@nixpkgs.nixlore.dev>
References: <305260@nixpkgs.nixlore.dev> <305260.rc1572440104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305260#discussion_r1572555916
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pcsc-tools/default.nix b/pkgs/tools/security/pcsc-tools/default.nix
> @@ -7,17 +7,22 @@
>  , makeWrapper
>  , pkg-config
>  , wrapGAppsHook
> -, systemd
> -, dbus
> +, systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd, systemd
> +, dbusSupport ? stdenv.isLinux, dbus

I don't think so. dbus is available on Darwin, but that doesn't mean it makes sense to build it for that platform. Though "if on Linux, enable dbus by default" is a good assumption.
