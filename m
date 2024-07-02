From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation/feature: How to configure GNOME Remote Desktop
Date: Tue, 02 Jul 2024 07:22:54 +0000
Message-ID: <266774.c2202154650@nixpkgs.nixlore.dev>
In-Reply-To: <266774@nixpkgs.nixlore.dev>
References: <266774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266774#issuecomment-2202154650
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would expect you just need to open a firewall port and set `enable` key in `/org/gnome/desktop/remote-desktop/rdp` GSetting schema to `true`. (The latter appears to be what GNOME Control Center and `grdctl rdp enable` does.)

`grdctl rdp set-port` appears to control `/org/gnome/desktop/remote-desktop/rdp/port` GSettings key (needs `uint16` value).
