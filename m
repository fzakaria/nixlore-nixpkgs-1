From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.spotifyd` generates incorrect/incomplete systemd service
Date: Wed, 30 Jul 2025 07:00:34 +0000
Message-ID: <354825.c3135091384@nixpkgs.nixlore.dev>
In-Reply-To: <354825@nixpkgs.nixlore.dev>
References: <354825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354825#issuecomment-3135091384
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream pulse/pipewire best practices seem to discourage system-wide daemons. It'd be interesting to know what their guidance is for audio from headless daemons. Maybe there's some way the spotifyd user can get a user-level daemon?

spotifyd also seems to have trouble accessing dbus, even with `dbus_type = "system"` (which should be the default for the NixOS module), and should probably be rebuilt with avahi integration rather than a built-in mDNS server that conflicts with avahi.
