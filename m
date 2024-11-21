From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hypridle: only run the service on Hyprland
Date: Thu, 21 Nov 2024 17:59:00 +0000
Message-ID: <355416.rc1852619531@nixpkgs.nixlore.dev>
In-Reply-To: <355416.rc1851394673@nixpkgs.nixlore.dev>
References: <355416@nixpkgs.nixlore.dev> <355416.rc1851394673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355416#discussion_r1852619531
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/wayland/hypridle.nix b/nixos/modules/services/wayland/hypridle.nix
> @@ -10,17 +10,31 @@ let
> [...]
> -      user.services.hypridle.wantedBy = [ "graphical-session.target" ];
> -      user.services.hypridle.path = [
> +    systemd.packages = [ cfg.package ];
> +
> +    systemd.user.services.hypridle = {
> +      # Service should be only be started on Hyprland
> +      # this target is started by UWSM
> +      wantedBy = [ "wayland-session@Hyprland.target" ];

Depending on `graphical-session.target`, is fine in my opinion.

When a WM managed by UWSM is terminated, graphical-session also stops. So I understand the partOf bit.

What I don't understand is why are we supposed to start it "before" `graphical-session`? Starting it after isn't correct?

> I'd prefer a stronger API than the Hyprland package's binary name here

Agreed. 

EDIT: I did read the above discussion about `before`, but still confused
