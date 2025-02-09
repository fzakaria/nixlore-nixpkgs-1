From: "jslay88" <jslay88@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium applications have EGL errors and graphical glitches when using Ozone Wayland
Date: Sun, 09 Feb 2025 15:04:38 +0000
Message-ID: <334175.c2646347220@nixpkgs.nixlore.dev>
In-Reply-To: <334175@nixpkgs.nixlore.dev>
References: <334175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334175#issuecomment-2646347220
X-GitHub-Login: jslay88
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this same issue with an NVIDIA 4090, 13900K on arch. Strangely enough, only in Brave. Chromium and Chrome both work and have hardware acceleration working.

EDIT:

Was able to solve this by removing `--enable-features=UseOzonePlatform --ozone-platform=wayland` from `~/.config/brave-flags.conf`. I cannot recall if I had added this or if it was added by an older version of the binary.  Had noticed this when comparing command line field on `chrome://gpu`/`brave://gpu` between Chromium and Brave.
