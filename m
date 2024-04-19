From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pcsclite, pcsc{-d,tools}: fix cross, {systemd,udev,dbus}Support flags
Date: Fri, 19 Apr 2024 19:17:41 +0000
Message-ID: <305260.rc1572822971@nixpkgs.nixlore.dev>
In-Reply-To: <305260.rc1572441565@nixpkgs.nixlore.dev>
References: <305260@nixpkgs.nixlore.dev> <305260.rc1572441565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305260#discussion_r1572822971
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pcsclite/default.nix b/pkgs/tools/security/pcsclite/default.nix
> @@ -10,13 +10,20 @@
>  , dbus
>  , polkit
>  , systemdLibs
> +, dbusSupport ? stdenv.isLinux
> +, systemdSupport ? stdenv.isLinux
> +, udevSupport ? dbusSupport

For systemd, yes. For dbus, see above.
