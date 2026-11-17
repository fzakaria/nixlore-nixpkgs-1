From: "mdesmedt" <mdesmedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No video output on VLC for AV1 encoded videos
Date: Tue, 17 Nov 2026 21:49:40 +0000
Message-ID: <299174.c6961984405@nixpkgs.nixlore.dev>
In-Reply-To: <299174@nixpkgs.nixlore.dev>
References: <299174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299174#issuecomment-6961984405
X-GitHub-Login: mdesmedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for supplying the file. It also does not play correctly on my copy of VLC, whereas `spbtv_sample_bipbop_av1_960x540_25fps.mp4` does. I've had Claude have a go at figuring this out, using these two files, and it concluded that the material difference between these both files is this specular situation:

> 1. The MP4 has no ctts box. Muxers usually leave it out when PTS equals DTS, which is the normal case for AV1 because it has no B-frame reordering. ffmpeg, which OBS uses, leaves it out. VLC's MP4 demuxer then sends packets with a DTS but no PTS. H.264 or HEVC in the same situation is fine, because ffmpeg's built-in decoders carry the DTS through.
> 2. VLC decodes AV1 through ffmpeg's libdav1d wrapper. That wrapper ignores the packet DTS. It does frame->pkt_dts = pkt->pts; (libavcodec/libdav1d.c, around line 435 in the ffmpeg 9.0.2 source I had on hand), so a missing PTS stays missing. VLC's avcodec module has nothing to fall back on and drops every frame.
> 
> MKV, WebM, --demux=avformat, or an MP4 that has a ctts box all supply a PTS, so they play. Strictly speaking it's a VLC bug: the decoder should fall back to the block's DTS, as VLC's own dav1d module does (modules/codec/dav1d.c:249).

An upstream issue for the same problem on Gentoo, though they also did not identify this "ctss box" problem: https://code.videolan.org/videolan/vlc/-/work_items/29466

Several distros like Debian and Fedora build VLC against `dav1d` directly as mentioned in https://github.com/NixOS/nixpkgs/issues/299174#issuecomment-5863991652 which fixes these issues. Windows and MacOS do this also as far as I can tell. I'd suggest doing doing this for nixpkgs too as it would bring its compatibility more in line with other platforms. The dav1d-through-ffmpeg codepath seems to be less compatible than using dav1d directly.

~Could we please reopen this issue? It hasn't actually been fixed yet.~

This should be actually fixed now with https://github.com/NixOS/nixpkgs/pull/589666
