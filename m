From: "koiuo" <koiuo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.spotifyd` generates incorrect/incomplete systemd service
Date: Wed, 13 Nov 2024 11:40:26 +0000
Message-ID: <354825.c2473327381@nixpkgs.nixlore.dev>
In-Reply-To: <354825@nixpkgs.nixlore.dev>
References: <354825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354825#issuecomment-2473327381
X-GitHub-Login: koiuo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

home-manager seems like an overkill for simple setups on single-board computers.

Solution I have in mind is
- use `StateDirectory` directive (if it does what I think it does) to allow for temp files creation required by pulse
- inspect pipewire.systemWide and pulseaudio.systemWide and add supplementary groups to the service `pipewire` and `pulse-access` correspondingly

If you confirm the issue and agree on the approach I can work on a PR a bit later.
