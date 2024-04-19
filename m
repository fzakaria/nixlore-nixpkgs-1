From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pcsclite, pcsc{-d,tools}: fix cross, {systemd,udev,dbus}Support flags
Date: Fri, 19 Apr 2024 14:11:14 +0000
Message-ID: <305260.rc1572440104@nixpkgs.nixlore.dev>
In-Reply-To: <305260.patch.132f097b479e@nixpkgs.nixlore.dev>
References: <305260@nixpkgs.nixlore.dev> <305260.patch.132f097b479e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305260#discussion_r1572440104
X-GitHub-Login: NickCao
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

`lib.meta.availableOn` also applies here, and within pcsclite.
