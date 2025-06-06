From: "aroffringa" <aroffringa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glight: init at 0.9.2
Date: Fri, 06 Jun 2025 09:20:15 +0000
Message-ID: <410800.c2948626192@nixpkgs.nixlore.dev>
In-Reply-To: <410800@nixpkgs.nixlore.dev>
References: <410800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410800#issuecomment-2948626192
X-GitHub-Login: aroffringa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not entirely. This part:
```
common/network/TCPSocket.cpp:158: connect(127.0.0.1:9010): Connection refused
...
ola/AutoStart.cpp:118: Failed to exec: No such file or directory
common/network/TCPSocket.cpp:158: connect(127.0.0.1:9010): Connection refused
DMX device threw exception: Setup of OLA client failed
No DMX device found, switching to dummy output.
```
suggests that OLA is not running or not working. If OLA is running, something else is going wrong. (OLA is required to output DMX. While programming can be done without a DMX device, to use glight to actually control lights this is necessary).

These two lines:
```
ALSA lib pcm.c:2793:(snd_pcm_open_noupdate) Unknown PCM pulse
Could not open alsa device: beat finder is not working.
```
suggest that Glight can't open the alsa device named 'pulse', which may imply pulse audio is not installed? The device name 'pulse' is currently hardcoded ; maybe I should make this a user setting. Not finding the audio device basically means that the beat finder won't work, and that playback of .flac files with lighting annotations isn't working.
