From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pcsclite, pcsc{-d,tools}: fix cross, {systemd,udev,dbus}Support flags
Date: Fri, 19 Apr 2024 14:12:16 +0000
Message-ID: <305260.rc1572441565@nixpkgs.nixlore.dev>
In-Reply-To: <305260.patch.4b0a16aad30d@nixpkgs.nixlore.dev>
References: <305260@nixpkgs.nixlore.dev> <305260.patch.4b0a16aad30d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305260#discussion_r1572441565
X-GitHub-Login: NickCao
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

Also check for availability?
