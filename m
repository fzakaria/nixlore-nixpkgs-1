From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pipewire Microphone detected but no Sound recieved
Date: Sat, 23 Dec 2023 23:17:58 +0000
Message-ID: <271847.c1868387663@nixpkgs.nixlore.dev>
In-Reply-To: <271847@nixpkgs.nixlore.dev>
References: <271847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271847#issuecomment-1868387663
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(maybe off-topic)
I have similar log output in `journalctl` when I try `pw-play`. I get no sound played from it (direct Pipewire client).
On the other hand when I try to play with `paplay` (via PulseAudio) it works normally despite going through Pipewire also.

Update: there is also https://gitlab.freedesktop.org/pipewire/pipewire/-/issues/3422 . In short user-enabled modules keep direct links to old store paths. After removing symlinks links and restarting `pipewire`/`pipewire-pulse` it seems like playing works again.
