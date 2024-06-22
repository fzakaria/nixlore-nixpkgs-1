From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: add webrtc support on wayland
Date: Sat, 22 Jun 2024 21:43:41 +0000
Message-ID: <321710.r2133942892@nixpkgs.nixlore.dev>
In-Reply-To: <321710@nixpkgs.nixlore.dev>
References: <321710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321710#pullrequestreview-2133942892
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> On wayland this is necessary or screen share will not work

as reported by others here and through my own testing, this doesn't seem to be the case. this should be handled by venmic - not electron directly - and it has been supported for months. this PR doesn't seem to be actually fixing anything

> as mentioned above the vesktop flatpak also enables this on ozone.

could you send a link to this? reading your previous comments, you don't actually mention this anywhere. the closest is a link you provided to the .env.example in the upstream repo [here](https://github.com/Vencord/Vesktop/blob/0e49e5e8f6bf3727a7d4bc0a4dfe12cf05fcfd5a/.env.example#L8), but the `--enable-webrtc-pipewire-capturer` flag from there doesn't seem to be used in the flatpak (you can search for it [here](https://github.com/search?q=repo%3Aflathub%2Fdev.vencord.Vesktop%20%22--enable-webrtc-pipewire-capturer%22&type=code)) and the `WebRTCPipeWireCapturer` flag you're adding here isn't either ([search results](https://github.com/search?q=repo%3Aflathub%2Fdev.vencord.Vesktop+%22WebRTCPipeWireCapturer%22&type=code))

> I have changed the commit message to better explain this

the commit message still doesn't explain this at all. the only change you made is adding "on wayland", but once again webrtc has always worked. this is enabling the webrtc *pipewire capturer*
