From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hypridle: only run the service on Hyprland
Date: Thu, 14 Nov 2024 14:53:52 +0000
Message-ID: <355416.c2476572994@nixpkgs.nixlore.dev>
In-Reply-To: <355416@nixpkgs.nixlore.dev>
References: <355416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355416#issuecomment-2476572994
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm all for it. Though I'm unsure of the route we should take to make hypridle depend on the Hyprland session:
> 
> 1. We simply add `.wantedBy = "wayland-session@hyprland\x2duwsm.desktop.target";`
> 2. We add `.serviceConfig.ExecCondition = ''${pkgs.systemd}/lib/systemd/systemd-xdg-activation-condition "Hyprland" ""'';`
> 
> Option 1 would allow users to add other targets as well (to run hypridle with other compositors), while option 2 would limit hypridle's use to Hyprland only.


Option 1 is not feasible without UWSM, we want to have it working without relying on UWSM if possible. A question also arises if Hypridle even works on other compositors.

Option 2 is good, but I suppose this will also work when UWSM is not enabled? (Does Hyprland implement XDG-activation-condition by itself?)
