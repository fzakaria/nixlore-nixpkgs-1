From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Mon, 07 Apr 2025 10:09:33 +0000
Message-ID: <396271.c2782800554@nixpkgs.nixlore.dev>
In-Reply-To: <396271@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#issuecomment-2782800554
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works on my machine, just takes a while. On KDE Plasma for example, `xdg-mime set-*` takes a long time, I've described why [here](https://github.com/NixOS/nixpkgs/pull/389363#issuecomment-2726486280) (relevant part after the logs codeblock). I don't get `plugin "qtquickcontrols2plugin" not found` either, no idea why (maybe because I use `nix-ld`?), but maybe it's better to not `rm -vrf $out/opt/freedownloadmanager/qml` anymore.

What happens if you use `XDG_DATA_DIRS="$(readlink ./result)" gio launch ~/.config/autostart/FDM.desktop` (after removing the line I mentioned in my review)?
