From: "xiej2520" <xiej2520@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No video output on VLC for AV1 encoded videos
Date: Mon, 28 Sep 2026 05:22:45 +0000
Message-ID: <299174.c5863991652@nixpkgs.nixlore.dev>
In-Reply-To: <299174@nixpkgs.nixlore.dev>
References: <299174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299174#issuecomment-5863991652
X-GitHub-Login: xiej2520
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `dav1d` to `buildInputs` so that vlc builds its plugin instead of using ffmpeg to decode worked for me.
Another workaround is to use `vlc --demux=avformat a.mp4`, it seems vlc's mp4 demuxer doesn't interact well with ffmpeg for av1 decoding.
