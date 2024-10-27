From: "vkraven" <vkraven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth not working on latest nixos-unstable commit
Date: Sun, 27 Oct 2024 15:44:47 +0000
Message-ID: <346443.c2440072610@nixpkgs.nixlore.dev>
In-Reply-To: <346443@nixpkgs.nixlore.dev>
References: <346443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346443#issuecomment-2440072610
X-GitHub-Login: vkraven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this issue as well, and it just got "fixed" after a rebuild. 

I'm not sure it's entirely related specifically to the 6.11 kernel, as mine has been pinned to `linux_6_10` on 24.05, whereas the rest of my system is on nixos-unstable.  My bluetooth issue was similar to @bobvanderlinden 's with `avdtp_connect_cb(): ... connection refused`, and went away after a `6.10.13` -> `6.10.14` upgrade. Upgrades / downgrades to `bluez` also didn't solve it.

I wonder whether all of us who experienced this issue are on Intel AX2XX chips on our host? It might have been something to do with the `ibt` code in `linux-firmware` (I've experience instability on bluetooth before that was solved with a `linux-firmware` upgrade). 

Alternatively, it could have been fixed by a change to the audio stack (`wireplumber`, `pulseaudio`, `pipewire`, etc.). But I find this less likely because my error was tied to `avdtp`  which presumably kicks in before the audio stack takes over.
