From: "edgar-vincent" <edgar-vincent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: squeezelite service cannot connect to Pulseaudio
Date: Tue, 25 Feb 2025 17:49:58 +0000
Message-ID: <271442.c2682844463@nixpkgs.nixlore.dev>
In-Reply-To: <271442@nixpkgs.nixlore.dev>
References: <271442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271442#issuecomment-2682844463
X-GitHub-Login: edgar-vincent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't seem to be able to make this work with `pipewire-pulse`, neither when squeezelite is run as a `DynamicUser` nor as a normal user.

Suggestions:
1. Either indicate that the `squeezelite.pulseAudio` option is only compatible with Pulseaudio (when run as a system-wide daemon), not `pipewire-pulse`. 
2. Or, if Pipewire is enabled in the user's configuration, add the dynamic user to the `pipewire` group, making it available to `pipewire-alsa` (which seems to work fine, I just tried).
3. Or remove the `squeezelite.pulseAudio` altogether, and consider that it belongs, for example, in a home-mananger configuration.
