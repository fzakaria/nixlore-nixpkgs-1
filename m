From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/qgroundcontrol: init module
Date: Tue, 09 Jul 2024 22:02:19 +0000
Message-ID: <325880.rc1671292113@nixpkgs.nixlore.dev>
In-Reply-To: <325880.rc1671271980@nixpkgs.nixlore.dev>
References: <325880@nixpkgs.nixlore.dev> <325880.rc1671271980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325880#discussion_r1671292113
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/qgroundcontrol.nix b/nixos/modules/programs/qgroundcontrol.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +
> +    # ModemManager is known to interfere with serial connections;
> +    # qgroundcontrol recommends disabling it
> +    systemd.services.ModemManager.enable = lib.mkDefault false;

The only use case I can think of where ModemManager and QGroundControl might be used simultaneously would be using a SIM card + data plan to have a portable ground control laptop.

I figured out you can tell ModemManager to ignore devices using udev rules. I'll replace this with a udev rule.
