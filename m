From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qgroundcontrol: fix qgroundcontrol module
Date: Tue, 03 Sep 2024 21:36:56 +0000
Message-ID: <336183.rc1742722486@nixpkgs.nixlore.dev>
In-Reply-To: <336183.rc1742710837@nixpkgs.nixlore.dev>
References: <336183@nixpkgs.nixlore.dev> <336183.rc1742710837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336183#discussion_r1742722486
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/qgroundcontrol.nix b/nixos/modules/programs/qgroundcontrol.nix
> @@ -40,12 +40,14 @@ in
> [...]
>      security.wrappers.qgroundcontrol = {
> -      source = lib.getExe cfg.package;
> -      owner = "root"; # Sensible default; not setuid so this is not a security risk
> -      group = "tty";
> -      setgid = true;
> +      source = pkgs.writeShellScript "qgroundcontrol-securitywrapper" ''
> +        exec ${lib.getExe pkgs.securitywrap} --reset-uid --set-real-gid dialout ${lib.getExe cfg.package} $@
> +      '';

Unfortunately, it looks like it, unless you want me to patch GTK to remove that check. But that check is there for a good reason.
