From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hypridle: only run the service on Hyprland
Date: Thu, 14 Nov 2024 15:47:47 +0000
Message-ID: <355416.c2476758771@nixpkgs.nixlore.dev>
In-Reply-To: <355416@nixpkgs.nixlore.dev>
References: <355416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355416#issuecomment-2476758771
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd lean towards the WantedBy solution then. But that just that alone won't solve our issue.

If we have two `wantedBy`s for example (without the conditions set on this PR), "graphical-session.target" and "wayland-session@Hyprland.target" it will still launch on other DEs not solving our issue. Again, we have to leave graphical-session be, as it should work without UWSM.

This will just bring us back to where we started.
