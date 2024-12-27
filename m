From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: pin ffmpeg to 4.x to fix VAAPI
Date: Fri, 27 Dec 2024 12:24:29 +0000
Message-ID: <367290.c2563652700@nixpkgs.nixlore.dev>
In-Reply-To: <367290@nixpkgs.nixlore.dev>
References: <367290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367290#issuecomment-2563652700
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure this was the right thing to do here. This wasn’t broken by https://github.com/NixOS/nixpkgs/pull/343567; VLC had its FFmpeg unpinned in https://github.com/NixOS/nixpkgs/pull/281043, and therefore this functionality was gone for the entire 24.05 release cycle without anyone noticing. It’s unfortunate that the current stable version of VLC requires deprecated FFmpeg APIs removed almost three years ago for VAAPI acceleration, but given that upstream have explicitly made the decision to [support FFmpeg 5](https://code.videolan.org/videolan/vlc/-/merge_requests/1245) and [FFmpeg 7](https://code.videolan.org/videolan/vlc/-/merge_requests/5574) in the 3.x branch with the omission of VAAPI support, and that our remaining use of FFmpeg 4 is extremely slim and we should really avoid adding more (indeed, AMD just cut a MIVisionX release that no longer requires FFmpeg 4, so the only other relevant remaining pins in tree are Spotify and REAPER, binary packages we have no control over), I don’t think this is something we should be adding another FFmpeg 4 pin for.

However, I realize that hardware decoding support is important for some use cases. It seems that the long‐awaited VLC 4.x branch supports VAAPI independently of FFmpeg, which is why nobody has been interested in putting in work to fix it for 3.x. Given that the 3.x branch is now almost seven years old, I would prefer one of the following solutions:

* Switch VLC back to a newer FFmpeg (it can be an unpinned FFmpeg 7 now that upstream have patched for that) and package the prerelease `vlc_4` separately for people who need this functionality.

* Bump the VLC package to the 4.x prerelease wholesale with the hope that they might finally deliver a stable release by 25.05 or that the Git HEAD will be stable enough to justify not shipping an ancient release branch with limited functionality when using newer libraries.

* Fedora have [some kind of patch](https://src.fedoraproject.org/rpms/vlc/blob/6709eef7e45da8c1c1ab8589ab39d79b60b053e8/f/vaapi-without-ffmepg4.patch) to build some kind of VAAPI functionality with FFmpeg 7. It seems like there is VAAPI functionality not tied to FFmpeg, so perhaps this would lead to an acceptable result?
