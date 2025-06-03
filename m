From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/graphical-desktop: add sessions to pathsToLink
Date: Tue, 03 Jun 2025 17:58:59 +0000
Message-ID: <411518.c2936523214@nixpkgs.nixlore.dev>
In-Reply-To: <411518@nixpkgs.nixlore.dev>
References: <411518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411518#issuecomment-2936523214
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should check if you launching the correct Hyprland setup from your DM. Because of this commit, there should be two options "Hyprland" "Hyprland (UWSM)".

Anyways, I now realise this PR shouldn't have been merged, as whether the DM can find the compositor to launch is controlled by `services.displayManager.sessionPackages`. Like this:

https://github.com/NixOS/nixpkgs/blob/910796cabe436259a29a72e8d3f5e180fc6dfacc/nixos/modules/programs/wayland/hyprland.nix#L112

I forgot there was `services.displayManager.sessionPackages`, otherwise I wouldn't have merged this. Revert incoming.
