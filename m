From: "StanAngeloff" <StanAngeloff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: viber: Unable to use camera
Date: Wed, 30 Jul 2025 14:16:52 +0000
Message-ID: <402911.c3136560401@nixpkgs.nixlore.dev>
In-Reply-To: <402911@nixpkgs.nixlore.dev>
References: <402911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402911#issuecomment-3136560401
X-GitHub-Login: StanAngeloff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI: Viber nix package is not regularly maintained and there is a bug in the fonts being way too spread, so I recommend to everyone to install Viber via flatpak. Even with flatpak pkg the camera issue persists, so I suspect that the problem is NixOS related and not application specific (could be due to the dynamic linking to libs like ffmpeg).

FYI FYI: I got fed up with Viber's font rendering bug, so [I had to](https://github.com/StanAngeloff/nix-meridian/blob/trunk/home/apps/viber/package.nix) [workaround it myself](https://github.com/StanAngeloff/nix-meridian/blob/trunk/home/apps/viber/fonts.conf). Turns out having _Noto Color Emoji_ in the font stack throws off rendering metrics. I ended up installing _OpenMoji Color_ in addition to _Noto_ and with the extra patch in place, Viber looks way better. Still no camera or video playback, though. I suspect it's something to do with `ffmpeg`, but haven't looked into it.
