From: "Atemo-C" <Atemo-C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenTabletDriver user service is missing
Date: Tue, 11 Jun 2024 21:20:02 +0000
Message-ID: <318274.c2161615052@nixpkgs.nixlore.dev>
In-Reply-To: <318274@nixpkgs.nixlore.dev>
References: <318274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318274#issuecomment-2161615052
X-GitHub-Login: Atemo-C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same thing here. Starting the daemon with `otd-daemon` after launch of one's desired desktop works, but it should not be needed with the option `hardware.opentabletdriver.daemon.enable = true;`.

The relevant behaviour of the module is present [in this section](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/nixos/modules/hardware/opentabletdriver.nix#L50), notably:
```nix
systemd.user.services.opentabletdriver = with pkgs; mkIf cfg.daemon.enable {
	description = "Open source, cross-platform, user-mode tablet driver";
	wantedBy = [ "graphical-session.target" ];
	partOf = [ "graphical-session.target" ];

	serviceConfig = {
		Type = "simple";
		ExecStart = "${cfg.package}/bin/otd-daemon";
		Restart = "on-failure";
	};
};
```

If this is of any use, I am running on the latest stable release of NixOS (currently 24.05), and I start the Hyprland Wayland compositor from the unstable branch straight from the TTY without a display/login manager.
