From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar: include the systemd user unit
Date: Tue, 10 Sep 2024 11:24:08 +0000
Message-ID: <340874.rc1751767064@nixpkgs.nixlore.dev>
In-Reply-To: <340874.rc1751750022@nixpkgs.nixlore.dev>
References: <340874@nixpkgs.nixlore.dev> <340874.rc1751750022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340874#discussion_r1751767064
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/waybar.nix b/nixos/modules/programs/wayland/waybar.nix
> @@ -11,12 +16,6 @@ in
> [...]
>      environment.systemPackages = [ cfg.package ];
> -    systemd.user.services.waybar = {
> -      description = "Waybar as systemd service";
> -      wantedBy = [ "graphical-session.target" ];
> -      partOf = [ "graphical-session.target" ];
> -      script = "${cfg.package}/bin/waybar";
> -    };
>    };

Don't packages in systemPackages get included already? I need to double check.
