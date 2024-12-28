From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: pin ffmpeg to 4.x to fix VAAPI
Date: Sat, 28 Dec 2024 10:17:15 +0000
Message-ID: <367290.c2564288796@nixpkgs.nixlore.dev>
In-Reply-To: <367290@nixpkgs.nixlore.dev>
References: <367290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367290#issuecomment-2564288796
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * Switch VLC back to a newer FFmpeg (it can be an unpinned FFmpeg 7 now that upstream have patched for that) and package the prerelease `vlc_4` separately for people who need this functionality.
> 
>     * Bump the VLC package to the 4.x prerelease wholesale with the hope that they might finally deliver a stable release by 25.05 or that the Git HEAD will be stable enough to justify not shipping an ancient release branch with limited functionality when using newer libraries.

Somebody already prepared a preliminary VLC package for nixpkgs: https://github.com/NixOS/nixpkgs/pull/362352 . Unfortunately, it is still extremely buggy (see the discussion there about how simply playing a video will crash it, the crash will go away after adding some random libraries, and then it comes back on a newer commit). I unfortunately do not think that any solution involving VLC 4 is going to be workable for this reason.

>     * Fedora have [some kind of patch](https://src.fedoraproject.org/rpms/vlc/blob/6709eef7e45da8c1c1ab8589ab39d79b60b053e8/f/vaapi-without-ffmepg4.patch) to build some kind of VAAPI functionality with FFmpeg 7. It seems like there is VAAPI functionality not tied to FFmpeg, so perhaps this would lead to an acceptable result?

Unfortunately pulling this patch, pinning to FFmpeg 6 (the build fails with 7) and even passing `--enable-libva` does not actually seem to produce a build capable of hardware acceleration (VAAPI is still not available in the settings and a lack of hardware acceleration in a test video is confirmed). In fact the build does not appear to be meaningfully different from the one without both the patch and `--enable-libva` (and indeed I think the patch only suppresses the build error when `--enable-libva` is passed but it won't actually work).

So I do think that for the moment staying on FFmpeg 4 is the least bad option. If it stops being maintained upstream or in nixpkgs before VLC 4 is ready (which is going to be any time soon now for some years already; in other words, don't hold your breath) then either the upstream support patch will be ported or hardware acceleration will be disabled again (sorry).
