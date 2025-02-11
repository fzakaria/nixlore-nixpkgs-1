From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teamspeak6-client: Prevents Audio Playback for other Applications
Date: Tue, 11 Feb 2025 09:24:26 +0000
Message-ID: <380970.c2650238249@nixpkgs.nixlore.dev>
In-Reply-To: <380970@nixpkgs.nixlore.dev>
References: <380970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380970#issuecomment-2650238249
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interestingly that this does not block your audio playback, perhaps a difference between desktops, I am currently using KDE.

It could be the difference with DEs, I'm using dwm on X11 that doesn't add any sound related config. Do you happen to be using KDE on wayland?

> But after adding libpulseaudio, TeamSpeak 6 actually accesses the audio devices via PulseAudio (proper device names, no square brackets with plughw).

I can reproduce this too, can you check if https://github.com/NixOS/nixpkgs/pull/381111 fixes your issue?

> In contrast to the BuildInputs, I don't think this list can be overwritten so easily with an overlay if another library is missing at some point. Therefore, it might make sense to store it in a way that can be overwritten and then call makeLibraryPath with it.

True, you'd have to override the entire `installPhase` unfortunately. We could add a parameter like `extraLibraries` or something, but I prefer fixing issues like these in nixpkgs over people using a bunch of fix overlays in their configs that should be upstreamed. I don't have a strong opinion on it though, if you think this could be more useful in the future we can include it.
