From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qgroundcontrol: fix qgroundcontrol module
Date: Fri, 20 Sep 2024 01:08:04 +0000
Message-ID: <336183.rc1767790955@nixpkgs.nixlore.dev>
In-Reply-To: <336183.rc1767598741@nixpkgs.nixlore.dev>
References: <336183@nixpkgs.nixlore.dev> <336183.rc1767598741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336183#discussion_r1767790955
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/qgroundcontrol.nix b/nixos/modules/programs/qgroundcontrol.nix
> @@ -40,13 +44,23 @@ in
> [...]
>  
> -    # Security wrapper
> -    security.wrappers.qgroundcontrol = {
> -      source = lib.getExe cfg.package;
> -      owner = "root"; # Sensible default; not setuid so this is not a security risk
> -      group = "tty";
> -      setgid = true;
> +    # Use mkSecurityWrapper to set the real group ID to dialout to allow for unprivileged access to serial ports without causing GTK to crash

GTK has a check to ensure that the effective user and group ID equals the real user and group ID. This is a reasonable check, and is therefore not something I want to disable. However, it does mean I have to use a wrapper, since setgid only changes the effective user ID and not the real user ID.
