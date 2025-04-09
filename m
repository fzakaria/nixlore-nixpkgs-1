From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MPV: does not check for userscripts from `/etc/mpv/scripts/`
Date: Wed, 09 Apr 2025 11:31:50 +0000
Message-ID: <397333.c2789374959@nixpkgs.nixlore.dev>
In-Reply-To: <397333@nixpkgs.nixlore.dev>
References: <397333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397333#issuecomment-2789374959
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mpv-player/mpv/blob/43ce03c519f6ca7e61c73616d4aa10ecb4a380d2/meson.build#L1729

The option to set would be -Dsysconfdir=/etc, but the build actually installs a file there (/etc/mpv/encoding-profiles.conf) which fails the build, and also that file probably should be present in the config dir. So yeah, seems infeasible.
