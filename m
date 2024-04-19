From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add nixos/ly module and package update
Date: Fri, 19 Apr 2024 08:00:28 +0000
Message-ID: <297434.c2066027584@nixpkgs.nixlore.dev>
In-Reply-To: <297434@nixpkgs.nixlore.dev>
References: <297434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434#issuecomment-2066027584
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Anomalocaridid Thanks! Looking at your config helped analyzing my problem!
I know how to build my system with this PR, that works fine. Hyprland itself starts fine for me when logging in through ly, but somehow all dependencies (waybar, gnome-keyring, etc) are started too early, before Hyprland is done starting.
The difference between our configs is that I'm relying on systemd user services to start things like waybar, and you're starting your eww bar from the Hyprland config with `exec-once`.
I think what's happening is that ly somehow decides too early that `graphical-session.target` is reached, when Hyprland isn't ready for that yet. I haven't looked into the reason or solution for that yet.
