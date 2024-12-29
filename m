From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: pin ffmpeg to 4.x to fix VAAPI
Date: Sun, 29 Dec 2024 12:48:37 +0000
Message-ID: <367290.c2564714627@nixpkgs.nixlore.dev>
In-Reply-To: <367290@nixpkgs.nixlore.dev>
References: <367290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367290#issuecomment-2564714627
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sad to hear that VLC 4 is a mess and VLC 3 is rotting with deprecated APIs. Is anyone able to test whether the VLC Fedora ships can use VAAPI hardware decoding? If it can’t and therefore at least one major distro considers the trade‐off of using a newer FFmpeg worthwhile, then my inclination is to leave this broken rather than keep another reference to FFmpeg 4 around, as it’s been like this since 24.05 and VLC upstream has made the explicit decision to support newer FFmpegs without VAAPI support. (OTOH, if it *can*, then we should figure out how they’re getting VAAPI to work with a newer FFmpeg and take whatever patches are required for it.)

I would really like to get rid of FFmpeg 4; it’s possible that the Spotify and REAPER binaries are actually ABI‐compatible with a newer version, which would leave nothing in the tree that truly needs it – I just haven’t had the time to try and verify whether that’s the case or not.
