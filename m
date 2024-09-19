From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qgroundcontrol: fix qgroundcontrol module
Date: Thu, 19 Sep 2024 21:08:30 +0000
Message-ID: <336183.rc1767598741@nixpkgs.nixlore.dev>
In-Reply-To: <336183.patch.765c9bf44e30@nixpkgs.nixlore.dev>
References: <336183@nixpkgs.nixlore.dev> <336183.patch.765c9bf44e30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336183#discussion_r1767598741
X-GitHub-Login: winterqt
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

This is a bit odd -- why exactly are you wrapping what seems to be a homemade setuid wrapper in another setuid wrapper?
