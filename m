From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv: extras;google;auto not found
Date: Thu, 23 Jan 2025 18:24:14 +0000
Message-ID: <373785.c2610639892@nixpkgs.nixlore.dev>
In-Reply-To: <373785@nixpkgs.nixlore.dev>
References: <373785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373785#issuecomment-2610639892
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous problem related to `SDL_CreateWindowRenderer` has been solved in the [this commit](https://github.com/NixOS/nixpkgs/pull/374102/commits/79b4e49db5cffea04d10e29a55e797e573307c7c), however, I get the bellow error. I have to mention when I run
```
ps -x | grep xwayland
```
I see that I am running xwayland.

Since I've never worked with `DHU` before, I am not sure if this is a problem with nixpkgs or my mkShell configs! @daniel-naegele, would you try it out and let me know? Thanks!
 
```
Android Auto - Desktop Head Unit
  Build: 2022-12-15-495552137
  Version: 2.1-linux

ALSA lib pcm.c:2793:(snd_pcm_open_noupdate) Unknown PCM cards.pcm.rear
ALSA lib pcm.c:2793:(snd_pcm_open_noupdate) Unknown PCM cards.pcm.center_lfe
ALSA lib pcm.c:2793:(snd_pcm_open_noupdate) Unknown PCM cards.pcm.side
ALSA lib pcm_route.c:878:(find_matching_chmap) Found no matching channel map
ALSA lib pcm_route.c:878:(find_matching_chmap) Found no matching channel map
ALSA lib pcm_route.c:878:(find_matching_chmap) Found no matching channel map
ALSA lib pcm_route.c:878:(find_matching_chmap) Found no matching channel map
[W]: No configuration specified - using default values.
[E]: Could not load configuration from '~/.android/headunit.ini'.
BoringSSL is the SSL implementation used in the receiver-lib.
Starting link. Requested protocol version: 1.7
[I]: Connecting over ADB to localhost:5277...
[E]: failed.
[E]: Remember to start the "Head Unit Server" and run:
adb forward tcp:5277 tcp:5277
[E]: Or to connect over USB transport, rerun with "-u" flag.
[E]: Failed to start Google Automotive Link.
```
