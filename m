From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodi does not detect (and prefer) pipewire unless forced to do so
Date: Wed, 28 Feb 2024 19:03:41 +0000
Message-ID: <291666.c1969660286@nixpkgs.nixlore.dev>
In-Reply-To: <291666@nixpkgs.nixlore.dev>
References: <291666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291666#issuecomment-1969660286
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My apologies for the wrong information. In Kodi 20 (Nexus), the default audio backend priority is pulseaudio > pipewire > alsa > sndio. You can see it [here](https://github.com/xbmc/xbmc/blob/Nexus/xbmc/platform/linux/PlatformLinux.cpp#L117) in the code. If you want to use pipewire, you either have to disable your pulseaudio service or set the env variable to force pipewire in Kodi.

In Kodi master, pipewire is [preferred](https://github.com/xbmc/xbmc/blob/master/xbmc/platform/linux/PlatformLinux.cpp#L121) over pulseaudio, so you could wait for this update as well.
