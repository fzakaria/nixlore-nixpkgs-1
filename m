From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: add cjson to obs-studio so RIST support is enabled
Date: Thu, 11 Apr 2024 14:18:41 +0000
Message-ID: <302830.c2049803808@nixpkgs.nixlore.dev>
In-Reply-To: <302830@nixpkgs.nixlore.dev>
References: <302830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302830#issuecomment-2049803808
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried actually testing this.
Seems like OBS is sending out... something, but can't tell if it's a valid stream or not.

I couldn't get it to work after following the steps here:
https://obsproject.com/kb/rist-protocol-streaming-guide

i.e., setting the stream URL to `rist://127.0.0.1:8899?cname=OBS&bandwidth=5000`, and trying to add the network stream `rist://@127.0.0.1:8899` in VLC. And opening the firewall for port 8899 for good measure.

VLC at least can't view the stream, and spams
```
[00007f6f9c001950] rist stream error: Malformed rtp packet header starting with 10, ignoring.
```
when run from terminal. That's with or without this PR.

Maybe VLC or ffmpeg needs some packaging change, but either way, we need some way to verify if RIST actually works or not.
