From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] ffmpeg_4: almost drop
Date: Thu, 13 Aug 2026 13:44:28 +0000
Message-ID: <336401.c5281248354@nixpkgs.nixlore.dev>
In-Reply-To: <336401@nixpkgs.nixlore.dev>
References: <336401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336401#issuecomment-5281248354
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran `strace` on the latest Spotify Version:
```bash
strace -f -e trace=openat,openat2 /nix/store/f73parrf71pqhnxmwhf73jjhg776dlr3-spotify-1.2.92.147.g5b8f9367/share/spotify/spotify 2> /tmp/spotify-strace.log
```
And I get the following highest Versions:
```
libavcodec.so.61
libavformat.so.61
```
So it should be possible to switch to `ffmpeg_7-headless`
