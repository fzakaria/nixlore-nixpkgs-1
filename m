From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dleyna: 0.7.0 -> 0.8.3
Date: Mon, 21 Apr 2025 10:23:51 +0000
Message-ID: <400157.rc2052232511@nixpkgs.nixlore.dev>
In-Reply-To: <400157.patch.e3aa1e001782@nixpkgs.nixlore.dev>
References: <400157@nixpkgs.nixlore.dev> <400157.patch.e3aa1e001782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400157#discussion_r2052232511
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/dleyna.nix b/nixos/modules/services/desktops/dleyna.nix

I tried testing it but so far I did not even manage to make it work in other applications.

- [x] I set up minidlnad (with videos, audio and pictures) on my router and verified that it works on VLC on Android.
- [x] Opened firewall ports on my desktop, not sure if necessary or complete: `sudo nixos-firewall-tool open tcp 2869` and `sudo nixos-firewall-tool open udp 1900`
- [ ] In VLC on Desktop, open View » Playlist, check that the server is listed in _Universal Plug'n'Play_: The tab is empty
- [ ] `${gupnp-tools}/bin/gssdp-discover --interface=wlp3s0` does not show any available messages.
- [x] Kill running dleyna processes if present, run `${dleyna}/libexec/dleyna-renderer-service` to let the new version bind to D-Bus address.
- [ ] Add `grilo-plugins` to `buildInputs` of `rhythmbox`, enable "Grilo media browser" plug-in: Nothing listed
- [ ] In GNOME Music, nothing listed.
- [ ] In GNOME Photos nothing is listed.
- [ ] In Totem, I get ton of `grl_source_resolve: assertion 'GRL_IS_SOURCE (source)' failed` criticals but same on master.
- [ ] `${gssdp-tools}/bin/gssdp-device-sniffer --interface=wlp3s0` does not show anything.
